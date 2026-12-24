#!/usr/bin/env bash
# usage: ./track.sh [--note "optional diary note"] [--replace-today] [--render-only]
# Snapshots oMLX version, runtime stack, non-secret global performance settings,
# and model catalog into history.jsonl, and regenerates history.md and models.md (en/ko/ja).
# With --render-only, regenerates markdown views locally from history.jsonl + model_notes.json without SSH.
set -euo pipefail
cd "$(dirname "$0")"
HOST="${STUDIO_SSH:-mac-studio}"

NOTE=""
REPLACE_TODAY="0"
RENDER_ONLY="0"
while [[ $# -gt 0 ]]; do
  case "$1" in
    --note)
      NOTE="${2:?missing value for --note}"
      shift 2
      ;;
    --replace-today)
      REPLACE_TODAY="1"
      shift
      ;;
    --render-only)
      RENDER_ONLY="1"
      shift
      ;;
    -h|--help)
      echo "usage: ./track.sh [--note \"optional diary note\"] [--replace-today] [--render-only]"
      exit 0
      ;;
    *)
      echo "unknown argument: $1" >&2
      exit 1
      ;;
  esac
done

PAYLOAD=""
if [[ "$RENDER_ONLY" != "1" ]]; then
# Key is consumed inside the Studio only. Only non-secret JSON comes back.
PAYLOAD=$(ssh -o BatchMode=yes "$HOST" bash <<'EOF'
python3 - <<'PY'
import glob, json, os, plistlib, subprocess, urllib.request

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

settings_raw = json.load(open(os.path.expanduser("~/.omlx/settings.json")))
key = settings_raw["auth"]["api_key"]

# Allowlist only non-secret performance/runtime global settings (never auth/network/tokens).
def pick(section, keys):
    src = settings_raw.get(section) or {}
    return {k: src[k] for k in keys if k in src}

global_settings = {
    "server": pick("server", (
        "burst_decode_mode",
        "preserve_mid_system_cache",
        "distributed_inference_enabled",
        "gpu_keep_warm_interval",
        "gpu_keep_warm_idle_window",
    )),
    "memory": pick("memory", (
        "prefill_memory_guard",
        "memory_guard_tier",
        "memory_guard_custom_ceiling_gb",
        "soft_threshold",
        "hard_threshold",
        "prefill_safe_zone_ratio",
        "prefill_min_chunk_tokens",
    )),
    "scheduler": pick("scheduler", (
        "max_concurrent_requests",
        "chunked_prefill",
        "prefill_priority",
        "concurrent_priority",
        "decode_fairness",
    )),
    "cache": pick("cache", (
        "enabled",
        "hot_cache_only",
        "gdn_ssd_split_enabled",
        "gdn_snapshot_storage",
        "gdn_sidecar_precision",
        "ssd_cache_max_size",
        "hot_cache_max_size",
        "ane_compile_cache",
        "initial_cache_blocks",
    )),
}

def get_json(url):
    req = urllib.request.Request(url, headers={"Authorization": f"Bearer {key}"})
    with urllib.request.urlopen(req, timeout=10) as r:
        return json.loads(r.read().decode())

health = get_json("http://127.0.0.1:8001/health")
v1_models = get_json("http://127.0.0.1:8001/v1/models").get("data", [])
admin_models = get_json("http://127.0.0.1:8001/admin/api/models").get("models", [])

print(json.dumps({
    "omlx_version": omlx_version,
    "omlx_build": omlx_build,
    "stack": {
        "omlx_build": omlx_build,
        "macos": cmd("sw_vers", "-productVersion"),
        "macos_build": cmd("sw_vers", "-buildVersion"),
        "mlx": pkg_ver("mlx"),
        "mlx_lm": pkg_ver("mlx_lm"),
        "mlx_vlm": pkg_ver("mlx_vlm"),
        "transformers": pkg_ver("transformers"),
    },
    "global_settings": global_settings,
    "health": health,
    "v1_models": v1_models,
    "admin_models": admin_models,
}, ensure_ascii=False))
PY
EOF
)
fi

DATE=$(date +%F) TIMESTAMP=$(date -Iseconds) NOTE="$NOTE" REPLACE_TODAY="$REPLACE_TODAY" RENDER_ONLY="$RENDER_ONLY" PAYLOAD="$PAYLOAD" python3 - <<'PY'
import json, os, re
from pathlib import Path

history_path = Path("history.jsonl")
private_models = set()
pm_path = Path(".private-models")
if pm_path.exists():
    private_models = {l.strip() for l in pm_path.read_text().splitlines() if l.strip() and not l.startswith("#")}
existing_rows = []
if history_path.exists():
    existing_rows = [json.loads(l) for l in history_path.read_text().splitlines() if l.strip()]

def infer_quant(model_id: str) -> str:
    m = re.search(r"(oQ\d+[a-z]?(?:-bf16)?(?:-mtp)?|bf16|fp16|\d+bit|Q\d+_[A-Z0-9_]+)", model_id, re.I)
    return m.group(1) if m else "-"

def fmt_ctx(ctx) -> str:
    if not ctx:
        return "-"
    n = int(ctx)
    if n >= 1048576 and n % 1048576 == 0:
        return f"{n // 1048576}M"
    if n >= 1024 and n % 1024 == 0:
        return f"{n // 1024}k"
    return str(n)

def flatten_dict(d: dict, prefix: str = "") -> dict:
    out = {}
    for k, v in (d or {}).items():
        key = f"{prefix}.{k}" if prefix else k
        if isinstance(v, dict):
            out.update(flatten_dict(v, key))
        else:
            out[key] = v
    return out

if os.environ.get("RENDER_ONLY") == "1":
    assert existing_rows, "history.jsonl is empty; run ./track.sh without --render-only first"
    row = existing_rows[-1]
    model_details = row.get("model_details") or []
else:
    payload = json.loads(os.environ["PAYLOAD"])
    health = payload["health"]
    v1_map = {m["id"]: m for m in payload["v1_models"]}
    admin_map = {m["id"]: m for m in payload["admin_models"]}
    all_ids = sorted(set(v1_map.keys()) | set(admin_map.keys()))

    model_details = []
    for mid in all_ids:
        am = admin_map.get(mid) or {}
        vm = v1_map.get(mid) or {}
        st = am.get("settings") or {}
        ctx = st.get("max_context_window") or vm.get("max_model_len")
        est_bytes = am.get("estimated_size") or 0
        ple_offload = bool(am.get("qwen4_ple_ssd_offload_forced") or st.get("qwen4_ple_ssd_offload"))
        model_details.append({
            "id": mid,
            "engine_type": am.get("engine_type") or vm.get("model_type") or "unknown",
            "quant": infer_quant(mid),
            "estimated_gb": round(est_bytes / 2**30, 1) if est_bytes else None,
            "ctx": ctx,
            "is_helper": bool(am.get("is_helper")),
            "flags": {
                "mtp": st.get("mtp_enabled"),
                "ple_ssd_offload": ple_offload,
                "turboquant_kv": bool(st.get("turboquant_kv_enabled")),
                "turboquant_kv_bits": st.get("turboquant_kv_bits") if st.get("turboquant_kv_enabled") else None,
                "ane_prefill": bool(st.get("qwen35_ane_prefill_enabled")),
                "a8_prefill": bool(st.get("a8_prefill_enabled")),
                "activation_fp16": bool(st.get("activation_fp16_enabled")),
            },
        })

    model_details = [md for md in model_details if not md.get("is_helper")]
    notes_path = Path("model_notes.json")
    notes_map = json.loads(notes_path.read_text()) if notes_path.exists() else {}
    for md in model_details:
        q = (notes_map.get(md["id"]) or {}).get("quant")
        if q:
            md["quant"] = q
    all_ids = sorted(md["id"] for md in model_details)

    row = {
        "date": os.environ["DATE"],
        "timestamp": os.environ["TIMESTAMP"],
        "omlx_version": payload["omlx_version"],
        "omlx_build": payload.get("omlx_build"),
        "stack": payload.get("stack"),
        "global_settings": payload.get("global_settings"),
        "default_model": health.get("default_model"),
        "models": all_ids,
        "model_details": model_details,
        "loaded": health.get("engine_pool", {}).get("loaded_count"),
    }
    if os.environ.get("NOTE"):
        row["note"] = os.environ["NOTE"]

    if private_models:
        private_row = row
        Path("private").mkdir(exist_ok=True)
        with Path("private/history.jsonl").open("a") as pf:
            pf.write(json.dumps(private_row, ensure_ascii=False) + "\n")
        row = {
            **row,
            "models": [m for m in row["models"] if m not in private_models],
            "model_details": [md for md in row["model_details"] if md["id"] not in private_models],
        }
        model_details = row["model_details"]
        if row.get("default_model") in private_models:
            row["default_model"] = "(private)"

    if os.environ.get("REPLACE_TODAY") == "1" and existing_rows and existing_rows[-1].get("date") == row["date"]:
        if not row.get("note") and existing_rows[-1].get("note"):
            row["note"] = existing_rows[-1]["note"]
        existing_rows.pop()

    prev = existing_rows[-1] if existing_rows else None
    if prev:
        prev_stack = prev.get("stack") or {}
        curr_stack = row.get("stack") or {}
        stack_diff = {
            k: f"{prev_stack.get(k)} -> {curr_stack.get(k)}"
            for k in ("macos", "mlx", "mlx_lm", "mlx_vlm")
            if prev_stack.get(k) != curr_stack.get(k)
        }
        prev_gs = flatten_dict(prev.get("global_settings") or {})
        curr_gs = flatten_dict(row.get("global_settings") or {})
        gs_diff = {
            k: f"{prev_gs.get(k)} -> {curr_gs.get(k)}"
            for k in sorted(set(prev_gs) | set(curr_gs))
            if prev_gs.get(k) != curr_gs.get(k)
        } if prev_gs else {}
        row["change"] = {
            "added": sorted(set(row["models"]) - set(prev.get("models", []))),
            "removed": sorted(set(prev.get("models", [])) - set(row["models"])),
            "version_bump": prev.get("omlx_version") != row["omlx_version"],
            "default_changed": prev.get("default_model") != row["default_model"],
            "stack_changed": stack_diff,
            "settings_changed": gs_diff,
        }

    existing_rows.append(row)
    history_path.write_text("\n".join(json.dumps(r, ensure_ascii=False) for r in existing_rows) + "\n")

# Regenerate history.md and models.md in en / ko / ja
I18N_HIST = {
    "en": {
        "title": "Local Model Usage History",
        "stack": "stack",
        "global_settings": "global settings",
        "default": "default",
        "models": "models",
        "change": "change",
        "note": "note",
        "ver_bump": "oMLX version upgrade",
        "def_chg": "default changed -> `{m}`",
        "added": "added",
        "removed": "removed",
        "models_title": "Installed Models",
        "models_meta": "Snapshot as of **{date}** · oMLX `{ver}` · default: `{default}`",
        "models_hint": "Edit qualitative roles/impressions in `model_notes.json` (`en`/`ko`/`ja`); `track.sh` merges them here automatically.",
    },
    "ko": {
        "title": "로컬 모델 사용 히스토리",
        "stack": "런타임 스택",
        "global_settings": "전역 설정",
        "default": "기본 모델",
        "models": "설치 모델",
        "change": "변경 사항",
        "note": "메모",
        "ver_bump": "oMLX 버전 업그레이드",
        "def_chg": "기본 모델 변경 -> `{m}`",
        "added": "추가",
        "removed": "제거",
        "models_title": "설치된 모델 목록",
        "models_meta": "**{date}** 기준 스냅샷 · oMLX `{ver}` · 기본 모델: `{default}`",
        "models_hint": "역할 및 체감 메모는 `model_notes.json`(`en`/`ko`/`ja`)에서 편집하면 `track.sh`가 자동으로 병합합니다.",
    },
    "ja": {
        "title": "ローカルモデル利用履歴",
        "stack": "ランタイムスタック",
        "global_settings": "グローバル設定",
        "default": "デフォルトモデル",
        "models": "導入モデル",
        "change": "変更点",
        "note": "メモ",
        "ver_bump": "oMLXバージョンアップグレード",
        "def_chg": "デフォルト変更 -> `{m}`",
        "added": "追加",
        "removed": "削除",
        "models_title": "導入済みモデル一覧",
        "models_meta": "**{date}** 時点スナップショット · oMLX `{ver}` · デフォルト: `{default}`",
        "models_hint": "役割や使用感メモは `model_notes.json`（`en`/`ko`/`ja`）を編集すると `track.sh` が自動で反映します。",
    },
}

def root_lang_nav(lang: str, filename: str) -> str:
    links = {
        "en": {"en": "**English**", "ko": f"[한국어](docs/ko/{filename})", "ja": f"[日本語](docs/ja/{filename})"},
        "ko": {"en": f"[English](../../{filename})", "ko": "**한국어**", "ja": f"[日本語](../ja/{filename})"},
        "ja": {"en": f"[English](../../{filename})", "ko": f"[한국어](../ko/{filename})", "ja": "**日本語**"},
    }[lang]
    return f"> 🌐 {links['en']} · {links['ko']} · {links['ja']}\n\n"

notes_map = {}
notes_path = Path("model_notes.json")
if notes_path.exists():
    notes_map = json.loads(notes_path.read_text())

def fmt_flags(fl: dict) -> str:
    if not fl:
        return "-"
    tags = []
    if fl.get("mtp") is True:
        tags.append("MTP")
    elif fl.get("mtp") is False:
        tags.append("no-MTP")
    if fl.get("ple_ssd_offload"):
        tags.append("PLE-SSD")
    if fl.get("turboquant_kv"):
        tags.append("TQ-KV")
    if fl.get("ane_prefill"):
        tags.append("ANE")
    if fl.get("a8_prefill"):
        tags.append("A8")
    if fl.get("activation_fp16"):
        tags.append("FP16")
    return ", ".join(tags) if tags else "-"

def pick_lang_text(val, lang: str) -> str:
    if isinstance(val, dict):
        return str(val.get(lang) or val.get("en") or "")
    return str(val or "")

out_roots = {
    "en": Path("."),
    "ko": Path("docs/ko"),
    "ja": Path("docs/ja"),
}

for lang, out_root in out_roots.items():
    out_root.mkdir(parents=True, exist_ok=True)
    t = I18N_HIST[lang]

    with (out_root / "history.md").open("w") as f:
        f.write(root_lang_nav(lang, "history.md"))
        f.write(f"# {t['title']}\n\n")
        for r in reversed(existing_rows):
            b = f" (build `{r['omlx_build']}`)" if r.get("omlx_build") else ""
            f.write(f"## {r['date']} · oMLX {r['omlx_version']}{b}\n\n")
            st = r.get("stack") or {}
            st_bits = [f"{k} `{st[k]}`" for k in ("macos", "mlx", "mlx_lm", "mlx_vlm") if st.get(k)]
            if st_bits:
                f.write(f"- {t['stack']}: " + " · ".join(st_bits) + "\n")
            gs = r.get("global_settings") or {}
            if gs:
                srv, mem, sch, cac = gs.get("server") or {}, gs.get("memory") or {}, gs.get("scheduler") or {}, gs.get("cache") or {}
                gs_bits = [
                    f"burst=`{srv.get('burst_decode_mode')}`",
                    f"chunked_prefill=`{sch.get('chunked_prefill')}`",
                    f"max_conc=`{sch.get('max_concurrent_requests')}`",
                    f"mem_guard=`{mem.get('memory_guard_tier')}` ({mem.get('soft_threshold')}/{mem.get('hard_threshold')})",
                    f"gdn_ssd_split=`{cac.get('gdn_ssd_split_enabled')}` ({cac.get('gdn_sidecar_precision')})",
                ]
                f.write(f"- {t['global_settings']}: " + " · ".join(gs_bits) + "\n")
            f.write(f"- {t['default']}: `{r['default_model']}`\n")
            f.write(f"- {t['models']} ({len(r['models'])}): " + ", ".join(f"`{m}`" for m in r["models"]) + "\n")
            c = r.get("change") or {}
            bits = []
            if c.get("version_bump"):
                bits.append(t["ver_bump"])
            if c.get("default_changed"):
                bits.append(t["def_chg"].format(m=r["default_model"]))
            if c.get("stack_changed"):
                bits.append("stack: " + ", ".join(f"{k} ({v})" for k, v in c["stack_changed"].items()))
            if c.get("settings_changed"):
                bits.append("settings: " + ", ".join(f"{k} ({v})" for k, v in c["settings_changed"].items()))
            if c.get("added"):
                bits.append(f"{t['added']}: " + ", ".join(f"`{m}`" for m in c["added"]))
            if c.get("removed"):
                bits.append(f"{t['removed']}: " + ", ".join(f"`{m}`" for m in c["removed"]))
            if bits:
                f.write(f"- {t['change']}: " + "; ".join(bits) + "\n")
            if r.get("note"):
                f.write(f"- {t['note']}: {r['note']}\n")
            f.write("\n")

    with (out_root / "models.md").open("w") as f:
        f.write(root_lang_nav(lang, "models.md"))
        f.write(f"# {t['models_title']}\n\n")
        f.write(t["models_meta"].format(date=row["date"], ver=row["omlx_version"], default=row["default_model"]) + "\n\n")
        f.write(f"> {t['models_hint']}\n\n")
        f.write("| model | engine | quant | size GB | ctx | flags | role | note |\n")
        f.write("|---|---|---|---:|---:|---|---|---|\n")
        for md in model_details:
            nm = notes_map.get(md["id"]) or {}
            role = pick_lang_text(nm.get("role"), lang) or "-"
            note = pick_lang_text(nm.get("note"), lang).replace("|", "/")
            quant = nm.get("quant") or md["quant"]
            sz = f"{md['estimated_gb']:.1f}" if md.get("estimated_gb") is not None else "-"
            f.write(
                f"| `{md['id']}` | {md['engine_type']} | {quant} | {sz} | {fmt_ctx(md.get('ctx'))} | {fmt_flags(md.get('flags'))} | {role} | {note} |\n"
            )

print(f"snapshot saved -> history.jsonl ({len(existing_rows)} rows), history.md & models.md regenerated (en/ko/ja)")
PY
