#!/usr/bin/env bash
# usage:
#   ./bench.sh scenarios/<name>.json                              # legacy scenario file
#   ./bench.sh --model <model_id> [--profile <path>]... [--note "..."] [--skip-accuracy]
#   ./bench.sh --all [--profile <path>]... [--note "..."] [--skip-accuracy]
#
# Default suite: throughput profiles/baseline.json + profiles/novel-ko.json + profiles/long-ctx.json,
# then accuracy.sh (kmmlu:50,gsm8k:50) for every selected model.
# Runs oMLX built-in benchmarks exclusively via the local gateway (8000 /v1/bench),
# captures runtime stack & model acceleration flags, archives raw JSON to results/raw/,
# appends normalized rows to results.jsonl, and regenerates results/*.md via report.py.
# The API key is consumed inside the Studio only.
set -euo pipefail
cd "$(dirname "$0")"
HOST="${STUDIO_SSH:-mac-studio}"

MODE=""
SCEN_FILE=""
MODEL_ID=""
NOTE_OVERRIDE=""
SKIP_ACCURACY="0"
PROFILES=()

usage() {
  cat <<'USAGE'
usage:
  ./bench.sh scenarios/<name>.json
  ./bench.sh --model <model_id> [--profile profiles/baseline.json ...] [--note "..."] [--skip-accuracy]
  ./bench.sh --all [--profile profiles/baseline.json ...] [--note "..."] [--skip-accuracy]

When --model or --all is used without --profile, runs the standard trio:
  profiles/baseline.json + profiles/novel-ko.json + profiles/long-ctx.json
Then runs accuracy.sh (kmmlu:50,gsm8k:50) for each selected model unless --skip-accuracy.
USAGE
}

if [[ $# -eq 0 ]]; then
  usage >&2
  exit 1
fi

while [[ $# -gt 0 ]]; do
  case "$1" in
    --all)
      MODE="all"
      shift
      ;;
    --model)
      MODE="model"
      MODEL_ID="${2:?missing value for --model}"
      shift 2
      ;;
    --profile)
      PROFILES+=("${2:?missing value for --profile}")
      shift 2
      ;;
    --note)
      NOTE_OVERRIDE="${2:?missing value for --note}"
      shift 2
      ;;
    --skip-accuracy)
      SKIP_ACCURACY="1"
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    -*)
      echo "unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
    *)
      if [[ -z "$MODE" ]]; then
        MODE="scenario"
        SCEN_FILE="$1"
        shift
      else
        echo "unexpected argument: $1" >&2
        exit 1
      fi
      ;;
  esac
done

discover_models() {
  ssh -o BatchMode=yes "$HOST" bash <<'EOF'
python3 - <<'PY'
import json, os, urllib.request
key = json.load(open(os.path.expanduser("~/.omlx/settings.json")))["auth"]["api_key"]
req = urllib.request.Request("http://127.0.0.1:8001/admin/api/models", headers={"Authorization": f"Bearer {key}"})
with urllib.request.urlopen(req, timeout=10) as r:
    models = json.loads(r.read().decode()).get("models", [])
chat_engines = {"batched", "simple", "vlm"}
ids = sorted(
    m["id"] for m in models
    if m.get("engine_type") in chat_engines and not m.get("is_helper")
)
for mid in ids:
    print(mid)
PY
EOF
}

run_one() {
  local SCEN_JSON="$1"
  local LABEL="$2"
  local SCEN_B64
  SCEN_B64=$(printf %s "$SCEN_JSON" | base64 | tr -d '\n')

  echo "bench start (via gateway FIFO + cleanup): $LABEL" >&2
  local OUT
  OUT=$(ssh -o BatchMode=yes -o ServerAliveInterval=30 -o ServerAliveCountMax=6 "$HOST" "SCEN_B64='$SCEN_B64' python3 -" <<'PY'
import base64, glob, json, os, plistlib, subprocess, sys, urllib.error, urllib.request

scen = json.loads(base64.b64decode(os.environ["SCEN_B64"]).decode())
key = json.load(open(os.path.expanduser("~/.omlx/settings.json")))["auth"]["api_key"]
auth_headers = {"Authorization": f"Bearer {key}"}

def cmd(*args):
    try:
        return subprocess.check_output(args, text=True, stderr=subprocess.DEVNULL).strip()
    except Exception:
        return None

plist_path = "/Applications/oMLX.app/Contents/Info.plist"
omlx_version = "unknown"
omlx_build = None
if os.path.exists(plist_path):
    with open(plist_path, "rb") as f:
        pl = plistlib.load(f)
    omlx_version = pl.get("CFBundleShortVersionString") or "unknown"
    omlx_build = pl.get("CFBundleVersion")

def pkg_ver(prefix):
    sp = "/Applications/oMLX.app/Contents/Resources/Python/framework-mlx-base/lib/python*/site-packages"
    for p in sorted(glob.glob(f"{sp}/{prefix}-*.dist-info")):
        name = os.path.basename(p).removesuffix(".dist-info")
        if name.startswith(prefix + "-"):
            return name[len(prefix) + 1:]
    return None

def get_json(url, timeout=15):
    req = urllib.request.Request(url, headers=auth_headers)
    with urllib.request.urlopen(req, timeout=timeout) as r:
        return json.loads(r.read().decode())

model_id = scen["model_id"]
v1_models = {m["id"]: m for m in get_json("http://127.0.0.1:8001/v1/models").get("data", [])}
admin_models = {m["id"]: m for m in get_json("http://127.0.0.1:8001/admin/api/models").get("models", [])}
vm = v1_models.get(model_id) or {}
am = admin_models.get(model_id) or {}
st = am.get("settings") or {}

model_info = {
    "id": model_id,
    "engine_type": am.get("engine_type") or vm.get("model_type"),
    "estimated_gb": round((am.get("estimated_size") or 0) / 2**30, 1) if am.get("estimated_size") else None,
    "ctx": st.get("max_context_window") or vm.get("max_model_len"),
    "flags": {
        "mtp": st.get("mtp_enabled"),
        "ple_ssd_offload": bool(am.get("qwen4_ple_ssd_offload_forced") or st.get("qwen4_ple_ssd_offload")),
        "turboquant_kv": bool(st.get("turboquant_kv_enabled")),
        "turboquant_kv_bits": st.get("turboquant_kv_bits") if st.get("turboquant_kv_enabled") else None,
        "ane_prefill": bool(st.get("qwen35_ane_prefill_enabled")),
        "a8_prefill": bool(st.get("a8_prefill_enabled")),
        "activation_fp16": bool(st.get("activation_fp16_enabled")),
    },
}

keys = (
    "model_id",
    "prompt_lengths",
    "context_profile",
    "batch_sizes",
    "generation_length",
    "warmup_mode",
    "align_prompt_to_ane",
    "force_lm_engine",
)
body = {k: scen[k] for k in keys if scen.get(k) is not None}

# Must go through the local gateway (8000) /v1/bench for exclusive FIFO and resident-model cleanup.
req = urllib.request.Request(
    "http://127.0.0.1:8000/v1/bench",
    data=json.dumps(body).encode(),
    headers={**auth_headers, "Content-Type": "application/json"},
    method="POST",
)
try:
    with urllib.request.urlopen(req, timeout=1800) as r:
        raw = json.loads(r.read().decode())
except urllib.error.HTTPError as e:
    err_body = e.read().decode(errors="replace")
    print(f"gateway /v1/bench failed (HTTP {e.code}): {err_body}", file=sys.stderr)
    sys.exit(1)

print(json.dumps({
    "meta": {
        "omlx_version": omlx_version,
        "stack": {
            "omlx_build": omlx_build,
            "macos": cmd("sw_vers", "-productVersion"),
            "macos_build": cmd("sw_vers", "-buildVersion"),
            "mlx": pkg_ver("mlx"),
            "mlx_lm": pkg_ver("mlx_lm"),
            "mlx_vlm": pkg_ver("mlx_vlm"),
            "transformers": pkg_ver("transformers"),
        },
    },
    "model_info": model_info,
    "raw": raw,
}, ensure_ascii=False))
PY
  ) || { echo "bench failed/timed out: $LABEL" >&2; return 1; }

  if ! DATE=$(date +%F) TIMESTAMP=$(date -Iseconds) SCENARIO="$SCEN_JSON" OUT="$OUT" python3 - <<'PY'
import json, os, re
from pathlib import Path

scen = json.loads(os.environ["SCENARIO"])
env_out = json.loads(os.environ["OUT"])

pm = Path(".private-models")
exclude = {l.strip() for l in pm.read_text().splitlines() if l.strip() and not l.startswith("#")} if pm.exists() else set()
meta = env_out["meta"]
mi = env_out["model_info"]
raw = env_out["raw"]

date_str = os.environ["DATE"]
ts_str = os.environ["TIMESTAMP"]
bench_id = raw.get("bench_id") or f"bench-{date_str}-{abs(hash(ts_str)) % 10**8}"

# Archive raw response JSON (contains no secrets), even for failed runs
raw_dir = Path("results/raw")
raw_dir.mkdir(parents=True, exist_ok=True)
safe_id = re.sub(r"[^A-Za-z0-9._-]+", "_", bench_id)
(raw_dir / f"{date_str}_{safe_id}.json").write_text(
    json.dumps({"date": date_str, "timestamp": ts_str, "scenario": scen, "meta": meta, "model_info": mi, "raw": raw}, indent=2, ensure_ascii=False) + "\n"
)

assert raw.get("status") == "completed", f"unexpected status: {raw.get('status')} ({raw.get('error_message', '')})"

def infer_quant(model_id: str) -> str | None:
    m = re.search(r"(oQ\d+[a-z]?(?:-bf16)?(?:-mtp)?|bf16|fp16|\d+bit|Q\d+_[A-Z0-9_]+)", model_id, re.I)
    return m.group(1) if m else None

quant = scen.get("quant") or infer_quant(scen["model_id"])
ctx = mi.get("ctx") or scen.get("ctx")

flags = dict(mi.get("flags") or {})
if raw.get("feature_flags"):
    flags["feature_flags"] = [ff.get("key") or ff.get("label") for ff in raw["feature_flags"] if isinstance(ff, dict)]

target = Path("private/results.jsonl") if scen["model_id"] in exclude else Path("results.jsonl")
target.parent.mkdir(parents=True, exist_ok=True)
with open(target, "a") as f:
    for r in raw["results"]:
        test_type = r.get("test_type", "single")
        batch_size = 1 if test_type == "single" else r.get("batch_size")
        peak_bytes = r.get("peak_memory_bytes")
        row = {
            "date": date_str,
            "timestamp": ts_str,
            "bench_id": bench_id,
            "valid": True,
            "host": "mac-studio",
            "chip": "M5 Ultra",
            "ram_gb": 96,
            "omlx_version": meta["omlx_version"],
            "stack": meta.get("stack"),
            "model": scen["model_id"],
            "quant": quant,
            "model_size_gb": mi.get("estimated_gb"),
            "ctx": ctx,
            "prompt_len": r["pp"],
            "gen_len": r["tg"],
            "batch": test_type,
            "batch_size": batch_size,
            "profile": raw.get("context_profile") or scen.get("context_profile"),
            "pp_tok_s": r.get("processing_tps"),
            "tg_tok_s": r.get("gen_tps"),
            "ttft_ms": r.get("ttft_ms"),
            "tpot_ms": r.get("tpot_ms"),
            "peak_mem_gb": round(peak_bytes / 2**30, 1) if peak_bytes is not None else None,
            "flags": flags,
            "system_metrics": r.get("system_metrics"),
            "kind": "throughput",
            "notes": scen.get("notes", ""),
        }
        f.write(json.dumps(row, ensure_ascii=False) + "\n")

print(f"version: {meta['omlx_version']} | append: {len(raw['results'])} rows -> {target} | raw -> results/raw/{date_str}_{safe_id}.json")
PY
  then
    echo "bench post-processing failed: $LABEL" >&2
    return 1
  fi

  python3 report.py || return 1
}

build_scen_from_profile() {
  local MODEL="$1"
  local PROFILE_PATH="$2"
  MODEL="$MODEL" PROFILE_PATH="$PROFILE_PATH" NOTE_OVERRIDE="$NOTE_OVERRIDE" python3 - <<'PY'
import json, os
p = json.load(open(os.environ["PROFILE_PATH"]))
p["model_id"] = os.environ["MODEL"]
if os.environ.get("NOTE_OVERRIDE"):
    base = p.get("notes", "")
    p["notes"] = f"{base}; {os.environ['NOTE_OVERRIDE']}" if base else os.environ["NOTE_OVERRIDE"]
print(json.dumps(p, ensure_ascii=False))
PY
}

if [[ "$MODE" == "scenario" ]]; then
  SCEN_JSON=$(cat "$SCEN_FILE")
  if [[ -n "$NOTE_OVERRIDE" ]]; then
    SCEN_JSON=$(SCEN_JSON="$SCEN_JSON" NOTE_OVERRIDE="$NOTE_OVERRIDE" python3 - <<'PY'
import json, os
s = json.loads(os.environ["SCEN_JSON"])
base = s.get("notes", "")
s["notes"] = f"{base}; {os.environ['NOTE_OVERRIDE']}" if base else os.environ["NOTE_OVERRIDE"]
print(json.dumps(s, ensure_ascii=False))
PY
    )
  fi
  run_one "$SCEN_JSON" "$SCEN_FILE"
  exit 0
fi

if [[ ${#PROFILES[@]} -eq 0 ]]; then
  PROFILES=("profiles/baseline.json" "profiles/novel-ko.json" "profiles/long-ctx.json")
fi

MODELS_LIST=()
if [[ "$MODE" == "model" ]]; then
  MODELS_LIST=("$MODEL_ID")
elif [[ "$MODE" == "all" ]]; then
  while IFS= read -r line; do
    [[ -n "$line" ]] && MODELS_LIST+=("$line")
  done < <(discover_models)
  echo "discovered ${#MODELS_LIST[@]} chat/VLM models on $HOST" >&2
fi

TOTAL=$(( ${#MODELS_LIST[@]} * ${#PROFILES[@]} ))
IDX=0
FAILS=()

for m in "${MODELS_LIST[@]}"; do
  for pf in "${PROFILES[@]}"; do
    IDX=$((IDX + 1))
    echo "[$IDX/$TOTAL] $m :: $pf" >&2
    SCEN_JSON=$(build_scen_from_profile "$m" "$pf")
    if ! run_one "$SCEN_JSON" "$m ($pf)"; then
      FAILS+=("$m ($pf)")
    fi
  done
  if [[ "$SKIP_ACCURACY" != "1" ]]; then
    ACC_ARGS=(--model "$m")
    [[ -n "$NOTE_OVERRIDE" ]] && ACC_ARGS+=(--note "$NOTE_OVERRIDE")
    echo "accuracy: $m" >&2
    if ! ./accuracy.sh "${ACC_ARGS[@]}"; then
      FAILS+=("$m (accuracy)")
    fi
  fi
done

if [[ "$MODE" == "all" ]]; then
  # Full sweeps churn large models in and out; pause the gateway, wait until idle, restart oMLX once, then resume.
  echo "post-bench: pausing gateway and requesting oMLX restart when idle..." >&2
  ssh -o BatchMode=yes -o ServerAliveInterval=30 -o ServerAliveCountMax=6 "$HOST" python3 - <<'PY' || echo "post-bench: oMLX restart skipped or failed (non-fatal)" >&2
import json, os, signal, subprocess, sys, time, urllib.request, urllib.error
key = json.load(open(os.path.expanduser("~/.omlx/settings.json")))["auth"]["api_key"]
def api(method, path, body=None, timeout=15, port=8001):
    data = json.dumps(body).encode() if body is not None else None
    h = {"Authorization": "Bearer " + key}
    if data is not None:
        h["Content-Type"] = "application/json"
    req = urllib.request.Request(f"http://127.0.0.1:{port}{path}", data=data, headers=h, method=method)
    with urllib.request.urlopen(req, timeout=timeout) as r:
        return json.loads(r.read().decode())

def omlx_idle():
    act = api("GET", "/admin/api/activity").get("active_models", {})
    q = api("GET", "/admin/api/bench/accuracy/queue/status")
    return (int(act.get("total_active_requests") or 0) == 0
            and int(act.get("total_waiting_requests") or 0) == 0
            and not q.get("running") and not q.get("queue"))

def gateway_idle():
    h = api("GET", "/health", port=8000)
    return not h.get("active") and int(h.get("queued") or 0) == 0

deadline = time.time() + 60
while time.time() < deadline:
    if omlx_idle() and gateway_idle():
        break
    time.sleep(2)
else:
    print("post-bench: busy for >60s, skipping restart", file=sys.stderr)
    sys.exit(0)

pids = subprocess.check_output(["pgrep", "-f", "project-gateway/dist/main.js"], text=True).split()
if not pids:
    print("post-bench: gateway pid not found, skipping restart", file=sys.stderr)
    sys.exit(0)
paused = []
try:
    for pid in pids:
        os.kill(int(pid), signal.SIGSTOP)
        paused.append(int(pid))
    time.sleep(0.5)
    # If a request slipped in between the idle check and SIGSTOP, resume and skip restart.
    if not omlx_idle():
        for pid in paused:
            os.kill(pid, signal.SIGCONT)
        paused.clear()
        print("post-bench: request arrived before pause, skipping restart", file=sys.stderr)
        sys.exit(0)
    api("POST", "/admin/api/server/restart")
    print("post-bench: oMLX restart requested (gateway paused)", file=sys.stderr)
    deadline = time.time() + 60
    healthy = False
    while time.time() < deadline:
        time.sleep(2)
        try:
            api("GET", "/v1/models", timeout=3)
            healthy = True
            break
        except Exception:
            pass
    if not healthy:
        print("post-bench: warning: oMLX not confirmed healthy within 60s", file=sys.stderr)
finally:
    for pid in paused:
        try:
            os.kill(pid, signal.SIGCONT)
        except ProcessLookupError:
            pass
    if paused:
        print("post-bench: gateway resumed", file=sys.stderr)
PY
fi

if [[ ${#FAILS[@]} -gt 0 ]]; then
  echo "COMPLETED WITH ${#FAILS[@]} FAILURE(S):" >&2
  for f in "${FAILS[@]}"; do
    echo "  - $f" >&2
  done
  exit 1
fi
if [[ "$SKIP_ACCURACY" != "1" ]]; then
  echo "ALL $TOTAL THROUGHPUT + ${#MODELS_LIST[@]} ACCURACY RUNS SUCCEEDED" >&2
else
  echo "ALL $TOTAL BENCHMARK RUNS SUCCEEDED" >&2
fi
