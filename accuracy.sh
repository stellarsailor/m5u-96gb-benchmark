#!/usr/bin/env bash
# usage:
#   ./accuracy.sh --model <model_id> [--benchmarks kmmlu:50,gsm8k:50] [--batch-size 8] [--thinking] [--note "..."]
#
# Runs oMLX built-in accuracy benchmarks via /admin/api/bench/accuracy/queue/add,
# archives raw results (including per-question breakdown) to results/raw/,
# appends summary rows (kind=accuracy) to results.jsonl, and regenerates reports.
# The API key is consumed strictly inside the Studio shell.
set -euo pipefail
cd "$(dirname "$0")"
HOST="${STUDIO_SSH:-mac-studio}"

MODEL_ID=""
BENCH_SPEC="kmmlu:50,gsm8k:50"
BATCH_SIZE="8"
THINKING="false"
SAMPLING="deterministic"
NOTE=""

usage() {
  cat <<'USAGE'
usage:
  ./accuracy.sh --model <model_id> [--benchmarks kmmlu:50,gsm8k:50] [--batch-size 8] [--thinking] [--note "..."]

Benchmarks format: comma-separated name:sample_size pairs (0 = full dataset).
Valid names: mmlu, mmlu_pro, kmmlu, cmmlu, jmmlu, hellaswag, truthfulqa,
             arc_challenge, winogrande, gsm8k, mathqa, humaneval, mbpp,
             livecodebench, bbq, safetybench
USAGE
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --model)
      MODEL_ID="${2:?missing value for --model}"
      shift 2
      ;;
    --benchmarks)
      BENCH_SPEC="${2:?missing value for --benchmarks}"
      shift 2
      ;;
    --batch-size)
      BATCH_SIZE="${2:?missing value for --batch-size}"
      shift 2
      ;;
    --thinking)
      THINKING="true"
      shift
      ;;
    --sampling)
      SAMPLING="${2:?missing value for --sampling}"
      shift 2
      ;;
    --note)
      NOTE="${2:?missing value for --note}"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "unknown argument: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

if [[ -z "$MODEL_ID" ]]; then
  echo "error: --model is required" >&2
  usage >&2
  exit 1
fi

REQ_JSON=$(MODEL_ID="$MODEL_ID" BENCH_SPEC="$BENCH_SPEC" BATCH_SIZE="$BATCH_SIZE" THINKING="$THINKING" SAMPLING="$SAMPLING" python3 - <<'PY'
import json, os
benchmarks = {}
for item in os.environ["BENCH_SPEC"].split(","):
    item = item.strip()
    if not item:
        continue
    name, size = item.split(":", 1)
    benchmarks[name.strip()] = int(size.strip())
print(json.dumps({
    "model_id": os.environ["MODEL_ID"],
    "benchmarks": benchmarks,
    "batch_size": int(os.environ["BATCH_SIZE"]),
    "enable_thinking": os.environ["THINKING"] == "true",
    "sampling_profile": os.environ["SAMPLING"],
}))
PY
)

REQ_B64=$(printf %s "$REQ_JSON" | base64 | tr -d '\n')
echo "accuracy start: $MODEL_ID ($BENCH_SPEC, batch=$BATCH_SIZE, thinking=$THINKING)" >&2

OUT_FILE=$(mktemp "${TMPDIR:-/tmp}/accuracy-out.XXXXXX")
trap 'rm -f "$OUT_FILE"' EXIT
ssh -o BatchMode=yes -o ServerAliveInterval=30 -o ServerAliveCountMax=6 "$HOST" "REQ_B64='$REQ_B64' python3 -" > "$OUT_FILE" <<'PY' || { echo "accuracy benchmark failed: $MODEL_ID" >&2; exit 1; }
import base64, glob, json, os, plistlib, subprocess, sys, time, urllib.error, urllib.request

req_body = json.loads(base64.b64decode(os.environ["REQ_B64"]).decode())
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

def api(method, path, body=None, timeout=30):
    data = json.dumps(body).encode() if body is not None else None
    headers = dict(auth_headers)
    if data is not None:
        headers["Content-Type"] = "application/json"
    req = urllib.request.Request(f"http://127.0.0.1:8001{path}", data=data, headers=headers, method=method)
    with urllib.request.urlopen(req, timeout=timeout) as r:
        return json.loads(r.read().decode())

# Politely wait for oMLX to become idle (2 consecutive idle polls, up to 180s)
# before starting accuracy benchmark (accuracy queue unloads resident models itself).
idle_streak = 0
wait_start = time.time()
while True:
    act = api("GET", "/admin/api/activity").get("active_models") or {}
    active = int(act.get("total_active_requests") or 0)
    waiting = int(act.get("total_waiting_requests") or 0)
    if active == 0 and waiting == 0:
        idle_streak += 1
        if idle_streak >= 2:
            break
    else:
        idle_streak = 0
    if time.time() - wait_start > 180:
        print(f"error: oMLX remained busy for >180s (active={active}, waiting={waiting})", file=sys.stderr)
        sys.exit(2)
    time.sleep(3)

qstat = api("GET", "/admin/api/bench/accuracy/queue/status")
if qstat.get("running") or qstat.get("queue"):
    print(f"error: accuracy queue busy: {qstat}", file=sys.stderr)
    sys.exit(2)

model_id = req_body["model_id"]
v1_models = {m["id"]: m for m in api("GET", "/v1/models").get("data", [])}
admin_models = {m["id"]: m for m in api("GET", "/admin/api/models").get("models", [])}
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

before_results = api("GET", "/admin/api/bench/accuracy/results").get("results", [])
before_count = len(before_results)

try:
    start_stat = api("POST", "/admin/api/bench/accuracy/queue/add", req_body, timeout=30)
except urllib.error.HTTPError as e:
    print(f"accuracy queue/add failed (HTTP {e.code}): {e.read().decode(errors='replace')}", file=sys.stderr)
    sys.exit(1)

bench_id = start_stat.get("current_bench_id") or "acc"
t0 = time.time()
last_log = 0.0
while True:
    time.sleep(5)
    st_now = api("GET", "/admin/api/bench/accuracy/queue/status")
    elapsed = time.time() - t0
    if elapsed - last_log >= 30:
        print(f"  [{model_id}] running={st_now.get('running')} phase={st_now.get('phase')} elapsed={elapsed:.0f}s", file=sys.stderr, flush=True)
        last_log = elapsed
    if not st_now.get("running") and not st_now.get("queue"):
        break
    if elapsed > 21600:
        print("error: accuracy benchmark timed out (>21600s)", file=sys.stderr)
        sys.exit(1)

after_results = api("GET", "/admin/api/bench/accuracy/results").get("results", [])
new_results = [r for r in after_results[before_count:] if r.get("model_id") == model_id]
if not new_results:
    print(f"error: no accuracy results produced for {model_id}", file=sys.stderr)
    sys.exit(1)

print(json.dumps({
    "bench_id": bench_id,
    "request": req_body,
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
    "results": new_results,
}, ensure_ascii=False))
PY

DATE=$(date +%F) TIMESTAMP=$(date -Iseconds) NOTE="$NOTE" OUT_FILE="$OUT_FILE" python3 - <<'PY'
import json, os, re
from pathlib import Path

with open(os.environ["OUT_FILE"]) as f:
    env_out = json.load(f)
req = env_out["request"]
meta = env_out["meta"]
mi = env_out["model_info"]
results = env_out["results"]
bench_id = env_out.get("bench_id") or "acc"

date_str = os.environ["DATE"]
ts_str = os.environ["TIMESTAMP"]
note = os.environ.get("NOTE") or ""

raw_dir = Path("results/raw")
raw_dir.mkdir(parents=True, exist_ok=True)
safe_model = re.sub(r"[^A-Za-z0-9._-]+", "_", req["model_id"])
safe_id = re.sub(r"[^A-Za-z0-9._-]+", "_", bench_id)
raw_path = raw_dir / f"acc_{date_str}_{safe_model}_{safe_id}.json"
raw_path.write_text(json.dumps({"date": date_str, "timestamp": ts_str, **env_out}, indent=2, ensure_ascii=False) + "\n")

def infer_quant(model_id: str) -> str | None:
    m = re.search(r"(oQ\d+[a-z]?(?:-bf16)?(?:-mtp)?|bf16|fp16|\d+bit|Q\d+_[A-Z0-9_]+)", model_id, re.I)
    return m.group(1) if m else None

quant = infer_quant(req["model_id"])
pm = Path(".private-models")
exclude = {l.strip() for l in pm.read_text().splitlines() if l.strip() and not l.startswith("#")} if pm.exists() else set()
target = Path("private/results.jsonl") if req["model_id"] in exclude else Path("results.jsonl")
target.parent.mkdir(parents=True, exist_ok=True)
with open(target, "a") as f:
    for r in results:
        row = {
            "date": date_str,
            "timestamp": ts_str,
            "bench_id": f"acc-{bench_id}",
            "valid": True,
            "kind": "accuracy",
            "host": "mac-studio",
            "chip": "M5 Ultra",
            "ram_gb": 96,
            "omlx_version": meta["omlx_version"],
            "stack": meta.get("stack"),
            "model": req["model_id"],
            "quant": quant,
            "model_size_gb": mi.get("estimated_gb"),
            "ctx": mi.get("ctx"),
            "flags": mi.get("flags"),
            "benchmark": r["benchmark"],
            "accuracy": r.get("accuracy"),
            "finished_accuracy": r.get("finished_accuracy"),
            "correct": r.get("correct"),
            "total": r.get("total"),
            "dataset_total": r.get("dataset_total"),
            "truncated_count": r.get("truncated_count"),
            "time_s": r.get("time_s"),
            "batch_size": req.get("batch_size"),
            "thinking_used": r.get("thinking_used"),
            "sampling_profile": r.get("sampling_profile"),
            "category_scores": r.get("category_scores"),
            "notes": note,
        }
        f.write(json.dumps(row, ensure_ascii=False) + "\n")

summary = ", ".join(f"{r['benchmark']}={r['accuracy']*100:.1f}%({r['correct']}/{r['total']})" for r in results)
print(f"version: {meta['omlx_version']} | accuracy [{req['model_id']}]: {summary} | raw -> {raw_path}")
PY

python3 report.py
