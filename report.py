#!/usr/bin/env python3
"""Regenerate multilingual (en / ko / ja) markdown benchmark reports from results.jsonl.

Generates:
  - results/{latest,by-model,diff,accuracy}.md         (English, canonical)
  - docs/ko/results/{latest,by-model,diff,accuracy}.md (Korean)
  - docs/ja/results/{latest,by-model,diff,accuracy}.md (Japanese)
"""

import json
import math
import re
import statistics
from collections import defaultdict
from pathlib import Path

REPO = Path(__file__).resolve().parent
RESULTS_JSONL = REPO / "results.jsonl"

LANG_DIRS = {
    "en": REPO / "results",
    "ko": REPO / "docs" / "ko" / "results",
    "ja": REPO / "docs" / "ja" / "results",
}

I18N = {
    "en": {
        "latest_title": "Latest Benchmark Results — oMLX {ver}",
        "latest_empty": "# Latest Benchmark Results\n\nNo valid throughput measurements recorded yet.\n",
        "host": "Host",
        "stack": "Stack",
        "baseline_label": "Baseline",
        "baseline_desc": "`gen_len=128`, isolated via `gateway /v1/bench` FIFO + resident-model cleanup",
        "leaderboard": "Leaderboard (Single Request — `PP / TG` tok/s)",
        "repeat_h2": "Repeat Statistics (Single Request — median, n, IQR, 95% CI)",
        "repeat_cols": ["model", "profile", "prompt", "n", "PP tok/s median (IQR; 95% CI)", "TG tok/s median (IQR; 95% CI)"],
        "repeat_note": "Values in the leaderboard are medians across valid repeated runs (n=1 where only one valid run exists). 95% CI uses a log-scale t interval for positive throughput values and reflects run-to-run uncertainty.",
        "batched": "Batched Concurrency",
        "acc_summary": "Accuracy Summary (oMLX {ver} — see `accuracy.md`)",
        "detailed": "Detailed Measurements (oMLX {ver})",
        "metrics_legend": "`peak GB`: MLX active peak · `phys GB`: OS process physical footprint peak · `GPU%`: avg/max · `therm`: macOS thermal pressure max (`0` = nominal)",
        "legacy_note": "Note: {n} invalid/superseded row(s) marked `valid: false` in `results.jsonl` are preserved for auditability and excluded from the tables above.",
        "diff_noise_note": "Note: Throughput values are medians across valid repeated runs where available (n=1 if only one run exists); run-to-run variance can reach ±10–20% from GPU clocks and background cache scans. Values differing by >20% between versions were re-measured, and earlier duplicate rows were marked `valid: false`.",
        "bymodel_title": "Benchmark History by Model",
        "bymodel_empty": "No valid measurements recorded yet.",
        "diff_title": "Cross-Version Benchmark Diff",
        "diff_empty": "No valid measurements recorded yet.",
        "diff_one_ver": "Only one oMLX version (`{v}`) is recorded so far: **{models} models**, **{keys} baseline measurement points**.",
        "diff_next_ver": "After upgrading oMLX and re-running `./bench.sh --all`, this file will automatically show per-model PP/TG/Memory Δ% against `{v}`.",
        "diff_comparing": "Comparing oMLX **`{prev}` → `{curr}`** ({n} matched points).",
        "diff_no_overlap": "No overlapping `(model, profile, prompt_len, batch)` points between the two versions.",
        "diff_mean": "**Mean Δ ({prev} → {curr})**",
        "acc_title": "Accuracy Benchmark Results",
        "acc_empty": "No accuracy benchmarks recorded yet. Run `./accuracy.sh --model <model_id>` to record.",
        "acc_summary_h2": "Summary — best available result per model",
        "acc_all_h2": "All Accuracy Runs",
        "acc_sample_note": "Note: The summary is limited to the current model catalog and picks the largest available sample per model/benchmark; it can merge historical runs across oMLX versions, so check All Accuracy Runs for version and date. Removed/historical models remain in All Accuracy Runs. Cells show the 95% Wilson score interval. Sampled runs (e.g. `n=50`) are for coarse comparison; treat small 1–2 question differences as within sampling variance.",
    },
    "ko": {
        "latest_title": "최신 벤치마크 결과 — oMLX {ver}",
        "latest_empty": "# 최신 벤치마크 결과\n\n아직 기록된 유효 처리량 측정 결과가 없습니다.\n",
        "host": "호스트",
        "stack": "런타임 스택",
        "baseline_label": "측정 기준",
        "baseline_desc": "`gen_len=128`, `gateway /v1/bench` FIFO 격리 및 상주 모델 사전 정리(eviction) 적용",
        "leaderboard": "리더보드 (단일 요청 — `PP / TG` tok/s)",
        "repeat_h2": "반복 측정 통계 (단일 요청 — 중앙값, n, IQR, 95% CI)",
        "repeat_cols": ["모델", "프로필", "프롬프트", "n", "PP tok/s 중앙값 (IQR; 95% CI)", "TG tok/s 중앙값 (IQR; 95% CI)"],
        "repeat_note": "리더보드 값은 유효한 반복 실행의 중앙값이며, 유효 실행이 1회뿐이면 n=1로 표시합니다. 95% CI는 양수 처리량에 로그 스케일 t-구간을 적용해 실행 간 불확실성을 나타냅니다.",
        "batched": "배치 동시성 (Batched Concurrency)",
        "acc_summary": "정확도 요약 (oMLX {ver} — 상세: `accuracy.md`)",
        "detailed": "전체 상세 측정 (oMLX {ver})",
        "metrics_legend": "`peak GB`: MLX 활성 피크 · `phys GB`: OS 프로세스 물리 메모리 피크 · `GPU%`: 평균/최대 · `therm`: macOS 열 압력 최대치 (`0` = 정상)",
        "legacy_note": "참고: `results.jsonl`에 `valid: false`로 표시된 무효/대체 {n}개 행은 감사 이력 보존을 위해 유지되며 위 표에서는 제외됩니다.",
        "diff_noise_note": "참고: 처리량 값은 유효한 반복 실행이 있으면 중앙값을 사용하며, 1회뿐이면 n=1입니다. GPU 클럭·백그라운드 캐시 스캔 영향으로 10~20% 편차가 날 수 있어요. 버전 간 20% 이상 차이 난 값은 재측정했고, 이전 중복 행은 `valid: false`로 표시했어요.",
        "bymodel_title": "모델별 벤치마크 히스토리",
        "bymodel_empty": "아직 기록된 유효 측정 결과가 없습니다.",
        "diff_title": "버전 간 벤치마크 비교 (Δ%)",
        "diff_empty": "아직 기록된 유효 측정 결과가 없습니다.",
        "diff_one_ver": "현재 oMLX `{v}` 단일 버전만 기록되어 있습니다: **{models}개 모델**, **{keys}개 기준 측정점**.",
        "diff_next_ver": "oMLX 업그레이드 후 `./bench.sh --all`을 실행하면 `{v}` 대비 모델별 PP/TG/메모리 증감률(Δ%)이 이 파일에 자동 생성됩니다.",
        "diff_comparing": "oMLX **`{prev}` → `{curr}`** 비교 ({n}개 일치 항목).",
        "diff_no_overlap": "두 버전 간 일치하는 `(model, profile, prompt_len, batch)` 항목이 없습니다.",
        "diff_mean": "**평균 Δ ({prev} → {curr})**",
        "acc_title": "정확도 벤치마크 결과",
        "acc_empty": "아직 기록된 정확도 벤치마크가 없습니다. `./accuracy.sh --model <model_id>`로 측정하세요.",
        "acc_summary_h2": "요약 — 모델별 최적 결과",
        "acc_all_h2": "전체 정확도 실행 기록",
        "acc_sample_note": "참고: 요약 표는 현재 모델 카탈로그로 한정하며 모델/벤치마크별 가장 큰 표본을 고르고 oMLX 버전이 다른 과거 실행을 합칠 수 있으니 버전과 날짜는 전체 정확도 실행 표에서 확인하세요. 삭제된 과거 모델은 전체 정확도 실행 표에만 남아 있어요. 각 셀의 괄호 안은 95% Wilson 신뢰구간이에요. 샘플 실행(예: `n=50`)은 양자화 간 큰 경향 비교용이며, 1~2문항 차이는 표본 오차 범위로 해석하세요.",
    },
    "ja": {
        "latest_title": "最新ベンチマーク結果 — oMLX {ver}",
        "latest_empty": "# 最新ベンチマーク結果\n\n有効なスループット測定結果はまだ記録されていません。\n",
        "host": "ホスト",
        "stack": "ランタイムスタック",
        "baseline_label": "測定基準",
        "baseline_desc": "`gen_len=128`、`gateway /v1/bench` による排他FIFOと常駐モデル事前解放（eviction）を適用",
        "leaderboard": "リーダーボード（単一リクエスト — `PP / TG` tok/s）",
        "repeat_h2": "反復測定統計（単一リクエスト — 中央値、n、IQR、95% CI）",
        "repeat_cols": ["モデル", "プロファイル", "プロンプト", "n", "PP tok/s 中央値（IQR; 95% CI）", "TG tok/s 中央値（IQR; 95% CI）"],
        "repeat_note": "リーダーボードの値は有効な反復実行の中央値で、有効実行が1回のみの場合は n=1 です。95% CI は正のスループット値にログスケールの t 区間を適用し、実行間の不確実性を示します。",
        "batched": "バッチ並列処理（Batched Concurrency）",
        "acc_summary": "精度サマリー（oMLX {ver} — 詳細: `accuracy.md`）",
        "detailed": "詳細測定ログ（oMLX {ver}）",
        "metrics_legend": "`peak GB`: MLXアクティブピーク · `phys GB`: OSプロセス物理メモリピーク · `GPU%`: 平均/最大 · `therm`: macOS熱圧力最大値（`0` = 正常）",
        "legacy_note": "注: `results.jsonl` 内の `valid: false` マーク付きの無効・差し替え行 {n} 件は監査履歴として保持しつつ、上記の表からは除外しています。",
        "diff_noise_note": "注: スループット値は有効な反復実行があれば中央値を使い、1回のみなら n=1 です。GPUクロックやバックグラウンドのキャッシュスキャンの影響で10〜20%のばらつきが出ることがあります。バージョン間で20%以上差が出た値は再測定し、以前の重複行は `valid: false` としています。",
        "bymodel_title": "モデル別ベンチマーク履歴",
        "bymodel_empty": "有効な測定結果はまだ記録されていません。",
        "diff_title": "バージョン間ベンチマーク比較（Δ%）",
        "diff_empty": "有効な測定結果はまだ記録されていません。",
        "diff_one_ver": "現在は oMLX `{v}` の1バージョンのみ記録されています（**{models}モデル**、**{keys}測定ポイント**）。",
        "diff_next_ver": "oMLXをアップグレードして `./bench.sh --all` を実行すると、`{v}` に対するモデル別 PP/TG/メモリ増減率（Δ%）が自動生成されます。",
        "diff_comparing": "oMLX **`{prev}` → `{curr}`** の比較（一致項目 {n} 件）。",
        "diff_no_overlap": "2バージョン間で一致する `(model, profile, prompt_len, batch)` 項目がありません。",
        "diff_mean": "**平均 Δ（{prev} → {curr}）**",
        "acc_title": "精度ベンチマーク結果",
        "acc_empty": "精度ベンチマークはまだ記録されていません。`./accuracy.sh --model <model_id>` で実行してください。",
        "acc_summary_h2": "サマリー — モデル別のベスト結果",
        "acc_all_h2": "全精度テスト履歴",
        "acc_sample_note": "注: サマリー表は現在のモデルカタログに限定し、モデル/ベンチマークごとに最大のサンプルを選びますが、oMLXバージョンの異なる過去実行を混在させることがあるため、バージョンと日付は全精度実行表で確認してください。削除済みの過去モデルは全精度実行表にのみ残しています。各セルの括弧内は95% Wilson信頼区間です。サンプル実行（例：`n=50`）は量子化間の傾向把握を目的としており、1〜2問の差は標本誤差の範囲として扱ってください。",
    },
}


def lang_nav(lang: str, filename: str) -> str:
    links = {
        "en": {
            "en": "**English**",
            "ko": f"[한국어](../docs/ko/results/{filename})",
            "ja": f"[日本語](../docs/ja/results/{filename})",
        },
        "ko": {
            "en": f"[English](../../../results/{filename})",
            "ko": "**한국어**",
            "ja": f"[日本語](../../ja/results/{filename})",
        },
        "ja": {
            "en": f"[English](../../../results/{filename})",
            "ko": f"[한국어](../../ko/results/{filename})",
            "ja": "**日本語**",
        },
    }
    row = links[lang]
    return f"> 🌐 {row['en']} · {row['ko']} · {row['ja']}"


def ver_key(v: str) -> tuple:
    parts = re.findall(r"\d+|[A-Za-z]+", str(v or "0"))
    return tuple((0, int(p)) if p.isdigit() else (1, p) for p in parts)


def fmt_num(v, digits=1, dash="-") -> str:
    if v is None:
        return dash
    try:
        return f"{float(v):.{digits}f}"
    except (TypeError, ValueError):
        return str(v)


def fmt_pct(v, digits=1, dash="-") -> str:
    if v is None:
        return dash
    try:
        return f"{float(v) * 100:.{digits}f}%"
    except (TypeError, ValueError):
        return str(v)


def fmt_ctx(ctx) -> str:
    if not ctx:
        return "-"
    n = int(ctx)
    if n >= 1048576 and n % 1048576 == 0:
        return f"{n // 1048576}M"
    if n >= 1024 and n % 1024 == 0:
        return f"{n // 1024}k"
    return str(n)


def fmt_flags(row: dict) -> str:
    flags = row.get("flags") or {}
    if not flags:
        return "-"
    tags = []
    if flags.get("mtp") is True:
        tags.append("MTP")
    elif flags.get("mtp") is False:
        tags.append("no-MTP")
    if flags.get("ple_ssd_offload") is True:
        tags.append("PLE-SSD")
    if flags.get("turboquant_kv") is True:
        bits = flags.get("turboquant_kv_bits")
        tags.append(f"TQ-KV({bits:g}b)" if bits else "TQ-KV")
    if flags.get("ane_prefill") is True:
        tags.append("ANE")
    if flags.get("a8_prefill") is True:
        tags.append("A8")
    if flags.get("activation_fp16") is True:
        tags.append("FP16")
    return ", ".join(tags) if tags else "-"


def fmt_batch(row: dict) -> str:
    b = row.get("batch", "single")
    bs = row.get("batch_size")
    if b == "single" or bs == 1:
        return "1"
    if bs:
        return f"x{bs}"
    return str(b)


def extract_sys_metrics(row: dict) -> tuple[str, str, str]:
    sm = row.get("system_metrics") or {}
    mem = sm.get("memory") or {}
    gpu = sm.get("gpu") or {}
    therm = sm.get("thermal") or {}

    phys = fmt_num(mem.get("phys_footprint_peak"))
    u_avg, u_max = gpu.get("util_avg"), gpu.get("util_max")
    if u_avg is not None and u_max is not None:
        gpu_s = f"{round(float(u_avg))}/{round(float(u_max))}%"
    elif u_max is not None:
        gpu_s = f"{round(float(u_max))}%"
    else:
        gpu_s = "-"
    t_max = therm.get("max")
    therm_s = str(t_max) if t_max is not None else "-"
    return phys, gpu_s, therm_s


def load_rows() -> list[dict]:
    if not RESULTS_JSONL.exists():
        return []
    exclude = set()
    pm = REPO / ".private-models"
    if pm.exists():
        exclude = {l.strip() for l in pm.read_text().splitlines() if l.strip() and not l.startswith("#")}
    rows = []
    with RESULTS_JSONL.open() as f:
        for line in f:
            line = line.strip()
            if line:
                row = json.loads(line)
                if row.get("model") not in exclude:
                    rows.append(row)
    return rows


def _model_notes() -> dict:
    p = REPO / "model_notes.json"
    if not p.exists():
        return {}
    try:
        data = json.loads(p.read_text())
    except Exception:
        return {}
    return {k: v for k, v in data.items() if isinstance(v, dict)}


def model_quant(model: str, fallback) -> str | None:
    note = _model_notes().get(model) or {}
    return note.get("quant") or fallback


def current_catalog_models() -> set[str]:
    return set(_model_notes().keys())


def row_sort_key(r: dict) -> tuple:
    return (
        r.get("date") or "",
        r.get("timestamp") or "",
        r.get("model") or "",
        r.get("profile") or r.get("benchmark") or "",
        int(r.get("prompt_len") or 0),
        str(r.get("batch") or ""),
    )


_T_CRIT_95 = {
    1: 12.706, 2: 4.303, 3: 3.182, 4: 2.776, 5: 2.571, 6: 2.447,
    7: 2.365, 8: 2.306, 9: 2.262, 10: 2.228, 11: 2.201, 12: 2.179,
    13: 2.160, 14: 2.145, 15: 2.131, 16: 2.120, 17: 2.110, 18: 2.101,
    19: 2.093, 20: 2.086, 25: 2.060, 30: 2.042,
}


def _percentile(sorted_vals: list[float], p: float) -> float:
    if len(sorted_vals) == 1:
        return sorted_vals[0]
    pos = (len(sorted_vals) - 1) * p
    lo = int(pos)
    hi = min(lo + 1, len(sorted_vals) - 1)
    return sorted_vals[lo] + (sorted_vals[hi] - sorted_vals[lo]) * (pos - lo)


def fmt_stat_cell(vals: list[float], digits: int = 1) -> str:
    clean = [float(v) for v in vals if v is not None]
    if not clean:
        return "-"
    med = statistics.median(clean)
    if len(clean) == 1:
        return f"{med:.{digits}f} (n=1)"
    ordered = sorted(clean)
    q1, q3 = _percentile(ordered, 0.25), _percentile(ordered, 0.75)
    sd = statistics.stdev(clean)
    if sd == 0:
        ci = f"{med:.{digits}f}–{med:.{digits}f}"
    else:
        tcrit = _T_CRIT_95.get(len(clean) - 1, 1.96)
        if all(v > 0 for v in clean):
            logs = [math.log(v) for v in clean]
            lmean = sum(logs) / len(logs)
            lhalf = tcrit * statistics.stdev(logs) / math.sqrt(len(logs))
            lo, hi = math.exp(lmean - lhalf), math.exp(lmean + lhalf)
        else:
            mean = sum(clean) / len(clean)
            half = tcrit * sd / math.sqrt(len(clean))
            lo, hi = max(0.0, mean - half), mean + half
        ci = f"{lo:.{digits}f}–{hi:.{digits}f}"
    return f"{med:.{digits}f} (IQR {q1:.{digits}f}–{q3:.{digits}f}; 95% CI {ci})"


def wilson_ci(correct: int, total: int, z: float = 1.96) -> tuple[float, float]:
    if total <= 0:
        return 0.0, 0.0
    p = correct / total
    denom = 1 + z * z / total
    center = (p + z * z / (2 * total)) / denom
    half = z * math.sqrt((p * (1 - p) + z * z / (4 * total)) / total) / denom
    return max(0.0, center - half), min(1.0, center + half)


def fmt_acc_cell(ar: dict | None) -> str:
    if not ar:
        return "-"
    acc = ar.get("accuracy")
    total = int(ar.get("total") or 0)
    correct = int(ar.get("correct") or 0)
    if total > 0 and acc is not None:
        lo, hi = wilson_ci(correct, total)
        return f"**{fmt_pct(acc)}** ({correct}/{total}; 95% CI {lo * 100:.1f}–{hi * 100:.1f}%)"
    return f"**{fmt_pct(acc)}** ({correct}/{total})"


_STD_PROMPT_LENS = (1024, 4096, 8192, 16384, 32768, 65536, 131072, 200000)


def normalize_prompt_len(pl: int) -> int:
    """Snap Splash/external-engine token counts to the nearest benchmark size."""
    if pl <= 0:
        return pl
    nearest = min(_STD_PROMPT_LENS, key=lambda x: abs(x - pl))
    return nearest if abs(nearest - pl) <= max(256, int(pl * 0.01)) else pl


def build_latest(tp_rows: list[dict], acc_rows: list[dict], invalid_count: int, lang: str) -> str:
    t = I18N[lang]
    nav = lang_nav(lang, "latest.md")
    if not tp_rows:
        return nav + "\n\n" + t["latest_empty"]

    latest_ver = max({r["omlx_version"] for r in tp_rows}, key=ver_key)
    ver_rows = [r for r in tp_rows if r["omlx_version"] == latest_ver]
    ver_rows.sort(key=row_sort_key)

    newest = ver_rows[-1]
    stack = newest.get("stack") or {}
    stack_bits = [f"oMLX `{latest_ver}`" + (f" (build `{stack['omlx_build']}`)" if stack.get("omlx_build") else "")]
    if stack.get("macos"):
        stack_bits.append(f"macOS `{stack['macos']}`")
    if stack.get("mlx"):
        stack_bits.append(f"mlx `{stack['mlx']}`")
    if stack.get("mlx_lm"):
        stack_bits.append(f"mlx-lm `{stack['mlx_lm']}`")
    if stack.get("mlx_vlm"):
        stack_bits.append(f"mlx-vlm `{stack['mlx_vlm']}`")

    single_samples: dict[tuple, list[dict]] = defaultdict(list)
    batch_latest: dict[tuple, dict] = {}
    models_meta: dict[str, dict] = {}
    for r in ver_rows:
        models_meta[r["model"]] = r
        b = fmt_batch(r)
        if b == "1":
            single_samples[(r["model"], r["profile"], normalize_prompt_len(int(r["prompt_len"])))].append(r)
        else:
            batch_latest[(r["model"], r["profile"], int(r["prompt_len"]), b)] = r

    single_latest: dict[tuple, dict] = {}
    for key, rs in single_samples.items():
        base = dict(rs[-1])
        base["pp_tok_s"] = statistics.median([float(r["pp_tok_s"]) for r in rs if r.get("pp_tok_s") is not None])
        base["tg_tok_s"] = statistics.median([float(r["tg_tok_s"]) for r in rs if r.get("tg_tok_s") is not None])
        peaks = [float(r["peak_mem_gb"]) for r in rs if r.get("peak_mem_gb") is not None]
        if peaks:
            base["peak_mem_gb"] = max(peaks)
        single_latest[key] = base

    has_64k = any(pl == 65536 and prof == "code_python" for (_, prof, pl) in single_latest)
    has_128k = any(pl == 131072 and prof == "code_python" for (_, prof, pl) in single_latest)

    pivot_cols = [
        ("code 1k", "code_python", 1024),
        ("code 4k", "code_python", 4096),
        ("code 32k", "code_python", 32768),
    ]
    if has_64k:
        pivot_cols.append(("code 64k", "code_python", 65536))
    if has_128k:
        pivot_cols.append(("code 128k", "code_python", 131072))
    pivot_cols.append(("novel_ko 4k", "novel_ko", 4096))

    header_cols = ["model", "quant", "size GB", "ctx", "flags"] + [c[0] for c in pivot_cols] + ["peak GB"]
    align_cols = ["---", "---", "---:", "---:", "---"] + ["---"] * len(pivot_cols) + ["---:"]

    lines = [
        nav,
        "",
        f"# {t['latest_title'].format(ver=latest_ver)}",
        "",
        f"- **{t['host']}**: `{newest.get('host', 'mac-studio')}` ({newest.get('chip', 'M5 Ultra')}, {newest.get('ram_gb', 96)}GB)",
        f"- **{t['stack']}**: {' · '.join(stack_bits)}",
        f"- **{t['baseline_label']}**: {t['baseline_desc']}",
        "",
        f"## {t['leaderboard']}",
        "",
        "| " + " | ".join(header_cols) + " |",
        "|" + "|".join(align_cols) + "|",
    ]

    def cell(model: str, profile: str, prompt: int) -> str:
        r = single_latest.get((model, profile, prompt))
        if not r:
            return "-"
        return f"{fmt_num(r.get('pp_tok_s'))} / **{fmt_num(r.get('tg_tok_s'))}**"

    def model_rank_key(model: str) -> tuple:
        r4 = single_latest.get((model, "code_python", 4096))
        r1 = single_latest.get((model, "code_python", 1024))
        tg = (r4 or r1 or {}).get("tg_tok_s") or 0.0
        return (-float(tg), model)

    for model in sorted(models_meta.keys(), key=model_rank_key):
        meta = models_meta[model]
        peaks = [
            r["peak_mem_gb"]
            for (m, _, _), r in single_latest.items()
            if m == model and r.get("peak_mem_gb") is not None
        ]
        max_peak = max(peaks) if peaks else meta.get("peak_mem_gb")
        row_cells = [
            f"`{model}`",
            str(model_quant(model, meta.get("quant")) or "-"),
            fmt_num(meta.get("model_size_gb")),
            fmt_ctx(meta.get("ctx")),
            fmt_flags(meta),
        ] + [cell(model, prof, pl) for (_, prof, pl) in pivot_cols] + [fmt_num(max_peak)]
        lines.append("| " + " | ".join(row_cells) + " |")

    if single_samples:
        cols = t["repeat_cols"]
        lines.extend(
            [
                "",
                f"## {t['repeat_h2']}",
                "",
                "| " + " | ".join(cols) + " |",
                "|---|---|---:|---:|---|---|",
            ]
        )
        for (m, prof, pl), rs in sorted(single_samples.items()):
            pp_vals = [r.get("pp_tok_s") for r in rs]
            tg_vals = [r.get("tg_tok_s") for r in rs]
            lines.append(
                "| "
                + " | ".join(
                    [
                        f"`{m}`",
                        str(prof),
                        str(pl),
                        str(len(rs)),
                        fmt_stat_cell(pp_vals),
                        fmt_stat_cell(tg_vals),
                    ]
                )
                + " |"
            )
        lines.extend(["", f"> {t['repeat_note']}"])

    if batch_latest:
        lines.extend(
            [
                "",
                f"## {t['batched']}",
                "",
                "| date | model | profile | prompt | batch | PP tok/s | TG tok/s | TTFT ms | TPOT ms | peak GB | phys GB | GPU% | therm |",
                "|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|",
            ]
        )
        for (_, _, _, _), r in sorted(batch_latest.items()):
            phys, gpu_s, therm_s = extract_sys_metrics(r)
            lines.append(
                "| "
                + " | ".join(
                    [
                        str(r.get("date")),
                        f"`{r['model']}`",
                        str(r.get("profile")),
                        str(r.get("prompt_len")),
                        fmt_batch(r),
                        fmt_num(r.get("pp_tok_s")),
                        fmt_num(r.get("tg_tok_s")),
                        fmt_num(r.get("ttft_ms")),
                        fmt_num(r.get("tpot_ms"), 2),
                        fmt_num(r.get("peak_mem_gb")),
                        phys,
                        gpu_s,
                        therm_s,
                    ]
                )
                + " |"
            )

    ver_acc = [r for r in acc_rows if r.get("omlx_version") == latest_ver]
    if ver_acc:
        acc_latest = {}
        suites = []
        acc_models = []
        for r in sorted(ver_acc, key=row_sort_key):
            key = (r["model"], r["benchmark"])
            prev = acc_latest.get(key)
            # Prefer the largest sample per model/benchmark (deep over sampled, thinking over small), then latest.
            if prev is None or (int(r.get("total") or 0), r.get("timestamp", "")) >= (int(prev.get("total") or 0), prev.get("timestamp", "")):
                acc_latest[key] = r
            if r["benchmark"] not in suites:
                suites.append(r["benchmark"])
            if r["model"] not in acc_models:
                acc_models.append(r["model"])
        suites.sort()
        acc_models.sort()
        lines.extend(
            [
                "",
                f"## {t['acc_summary'].format(ver=latest_ver)}",
                "",
                "| model | quant | " + " | ".join(suites) + " |",
                "|---|---|" + "|".join(["---"] * len(suites)) + "|",
            ]
        )
        for m in acc_models:
            sample = next(r for r in reversed(sorted(ver_acc, key=row_sort_key)) if r["model"] == m)
            cells = []
            for s in suites:
                ar = acc_latest.get((m, s))
                cells.append(fmt_acc_cell(ar))
            lines.append("| " + " | ".join([f"`{m}`", str(sample.get("quant") or "-")] + cells) + " |")

    lines.extend(
        [
            "",
            f"## {t['detailed'].format(ver=latest_ver)}",
            "",
            f"> {t['metrics_legend']}",
            "",
            "| date | model | profile | prompt | batch | PP tok/s | TG tok/s | TTFT ms | TPOT ms | peak GB | phys GB | GPU% | therm | flags |",
            "|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|",
        ]
    )
    for r in ver_rows:
        phys, gpu_s, therm_s = extract_sys_metrics(r)
        lines.append(
            "| "
            + " | ".join(
                [
                    str(r.get("date")),
                    f"`{r['model']}`",
                    str(r.get("profile")),
                    str(r.get("prompt_len")),
                    fmt_batch(r),
                    fmt_num(r.get("pp_tok_s")),
                    fmt_num(r.get("tg_tok_s")),
                    fmt_num(r.get("ttft_ms")),
                    fmt_num(r.get("tpot_ms"), 2),
                    fmt_num(r.get("peak_mem_gb")),
                    phys,
                    gpu_s,
                    therm_s,
                    fmt_flags(r),
                ]
            )
            + " |"
        )

    if invalid_count:
        lines.extend(["", f"> {t['legacy_note'].format(n=invalid_count)}"])
    return "\n".join(lines) + "\n"


def build_by_model(tp_rows: list[dict], lang: str) -> str:
    t = I18N[lang]
    nav = lang_nav(lang, "by-model.md")
    if not tp_rows:
        return f"{nav}\n\n# {t['bymodel_title']}\n\n{t['bymodel_empty']}\n"

    grouped: dict[str, list[dict]] = defaultdict(list)
    for r in tp_rows:
        grouped[r["model"]].append(r)

    lines = [nav, "", f"# {t['bymodel_title']}", ""]
    for model in sorted(grouped.keys()):
        rows = sorted(grouped[model], key=row_sort_key)
        latest = rows[-1]
        lines.append(f"## `{model}`")
        lines.append("")
        meta_bits = []
        if latest.get("quant"):
            meta_bits.append(f"quant: `{latest['quant']}`")
        if latest.get("model_size_gb"):
            meta_bits.append(f"size: `{fmt_num(latest['model_size_gb'])} GB`")
        if latest.get("ctx"):
            meta_bits.append(f"ctx: `{fmt_ctx(latest['ctx'])}`")
        if meta_bits:
            lines.append("- " + " · ".join(meta_bits))
            lines.append("")
        lines.append(
            "| date | version | profile | prompt | batch | PP tok/s | TG tok/s | TTFT ms | TPOT ms | peak GB | phys GB | GPU% | therm | flags | notes |"
        )
        lines.append("|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---|")
        for r in rows:
            phys, gpu_s, therm_s = extract_sys_metrics(r)
            lines.append(
                "| "
                + " | ".join(
                    [
                        str(r.get("date")),
                        str(r.get("omlx_version")),
                        str(r.get("profile")),
                        str(r.get("prompt_len")),
                        fmt_batch(r),
                        fmt_num(r.get("pp_tok_s")),
                        fmt_num(r.get("tg_tok_s")),
                        fmt_num(r.get("ttft_ms")),
                        fmt_num(r.get("tpot_ms"), 2),
                        fmt_num(r.get("peak_mem_gb")),
                        phys,
                        gpu_s,
                        therm_s,
                        fmt_flags(r),
                        str(r.get("notes") or "").replace("|", "/"),
                    ]
                )
                + " |"
            )
        lines.append("")
    return "\n".join(lines)


def build_diff(tp_rows: list[dict], lang: str) -> str:
    t = I18N[lang]
    nav = lang_nav(lang, "diff.md")
    versions = sorted({r["omlx_version"] for r in tp_rows}, key=ver_key)
    lines = [nav, "", f"# {t['diff_title']}", ""]
    if len(versions) < 2:
        if not versions:
            lines.append(t["diff_empty"])
        else:
            v = versions[0]
            keys = {
                (r["model"], r["profile"], int(r["prompt_len"]), fmt_batch(r))
                for r in tp_rows
                if r["omlx_version"] == v
            }
            models = {r["model"] for r in tp_rows if r["omlx_version"] == v}
            lines.append(t["diff_one_ver"].format(v=v, models=len(models), keys=len(keys)))
            lines.append("")
            lines.append(t["diff_next_ver"].format(v=v))
        return "\n".join(lines) + "\n"

    prev_v, curr_v = versions[-2], versions[-1]

    def latest_map(ver: str) -> dict[tuple, dict]:
        grouped: dict[tuple, list[dict]] = defaultdict(list)
        for r in sorted([x for x in tp_rows if x["omlx_version"] == ver], key=row_sort_key):
            key = (r["model"], r.get("checkpoint") or "", r["profile"], normalize_prompt_len(int(r["prompt_len"])), fmt_batch(r))
            grouped[key].append(r)
        out = {}
        for key, rs in grouped.items():
            base = dict(rs[-1])
            for field in ("pp_tok_s", "tg_tok_s"):
                vals = [float(x[field]) for x in rs if x.get(field) is not None]
                if vals:
                    base[field] = statistics.median(vals)
            peaks = [float(x["peak_mem_gb"]) for x in rs if x.get("peak_mem_gb") is not None]
            if peaks:
                base["peak_mem_gb"] = max(peaks)
            out[key] = base
        return out

    prev_map = latest_map(prev_v)
    curr_map = latest_map(curr_v)
    common = sorted(set(prev_map.keys()) & set(curr_map.keys()))

    lines.append(t["diff_comparing"].format(prev=prev_v, curr=curr_v, n=len(common)))
    lines.append("")
    if not common:
        lines.append(t["diff_no_overlap"])
        return "\n".join(lines) + "\n"

    pp_deltas, tg_deltas = [], []
    lines.append(
        f"| model | profile | prompt | batch | PP ({prev_v} → {curr_v}) | PP Δ% | TG ({prev_v} → {curr_v}) | TG Δ% | Peak GB Δ |"
    )
    lines.append("|---|---|---:|---:|---|---:|---|---:|---:|")

    def pct(old, new) -> tuple[str, float | None]:
        if not old or new is None:
            return "-", None
        d = (float(new) - float(old)) / float(old) * 100.0
        sign = "+" if d >= 0 else ""
        return f"{sign}{d:.1f}%", d

    for k in common:
        model, _checkpoint, profile, prompt, batch = k
        a, b = prev_map[k], curr_map[k]
        pp_s, pp_d = pct(a.get("pp_tok_s"), b.get("pp_tok_s"))
        tg_s, tg_d = pct(a.get("tg_tok_s"), b.get("tg_tok_s"))
        if pp_d is not None:
            pp_deltas.append(pp_d)
        if tg_d is not None:
            tg_deltas.append(tg_d)
        mem_s = "-"
        if a.get("peak_mem_gb") is not None and b.get("peak_mem_gb") is not None:
            md = float(b["peak_mem_gb"]) - float(a["peak_mem_gb"])
            mem_s = f"{'+' if md >= 0 else ''}{md:.1f}"
        lines.append(
            "| "
            + " | ".join(
                [
                    f"`{model}`",
                    profile,
                    str(prompt),
                    batch,
                    f"{fmt_num(a.get('pp_tok_s'))} → {fmt_num(b.get('pp_tok_s'))}",
                    pp_s,
                    f"{fmt_num(a.get('tg_tok_s'))} → {fmt_num(b.get('tg_tok_s'))}",
                    tg_s,
                    mem_s,
                ]
            )
            + " |"
        )

    lines.append("")
    if pp_deltas or tg_deltas:
        avg_pp = sum(pp_deltas) / len(pp_deltas) if pp_deltas else 0.0
        avg_tg = sum(tg_deltas) / len(tg_deltas) if tg_deltas else 0.0
        lines.append(
            f"- {t['diff_mean'].format(prev=prev_v, curr=curr_v)}: PP `{'+' if avg_pp >= 0 else ''}{avg_pp:.1f}%`, TG `{'+' if avg_tg >= 0 else ''}{avg_tg:.1f}%`"
        )
    lines.append("")
    lines.append(f"> {t['diff_noise_note']}")
    return "\n".join(lines) + "\n"


def build_accuracy(acc_rows: list[dict], lang: str) -> str:
    t = I18N[lang]
    nav = lang_nav(lang, "accuracy.md")
    lines = [nav, "", f"# {t['acc_title']}", ""]
    if not acc_rows:
        lines.append(t["acc_empty"])
        return "\n".join(lines) + "\n"

    rows = sorted(acc_rows, key=row_sort_key)
    catalog = current_catalog_models()
    summary_rows = [r for r in rows if not catalog or r["model"] in catalog]
    suites = sorted({r["benchmark"] for r in summary_rows})
    models = sorted({r["model"] for r in summary_rows})
    latest_map = {}
    for r in rows:
        key = (r["model"], r["benchmark"])
        prev = latest_map.get(key)
        # Prefer the largest sample per model/benchmark (deep over sampled), then latest.
        if prev is None or (int(r.get("total") or 0), r.get("timestamp", "")) >= (int(prev.get("total") or 0), prev.get("timestamp", "")):
            latest_map[key] = r

    lines.extend(
        [
            f"## {t['acc_summary_h2']}",
            "",
            "| model | quant | size GB | flags | " + " | ".join(suites) + " |",
            "|---|---|---:|---|" + "|".join(["---"] * len(suites)) + "|",
        ]
    )
    for m in models:
        sample = next(r for r in reversed(sorted(summary_rows, key=row_sort_key)) if r["model"] == m)
        cells = []
        for s in suites:
            r = latest_map.get((m, s))
            cells.append(fmt_acc_cell(r))
        lines.append(
            "| "
            + " | ".join(
                [
                    f"`{m}`",
                    str(model_quant(m, sample.get("quant")) or "-"),
                    fmt_num(sample.get("model_size_gb")),
                    fmt_flags(sample),
                ]
                + cells
            )
            + " |"
        )

    lines.extend(
        [
            "",
            f"> {t['acc_sample_note']}",
            "",
            f"## {t['acc_all_h2']}",
            "",
            "| date | version | model | benchmark | accuracy | finished acc | correct/total | truncated | time s | batch | thinking | sampling | notes |",
            "|---|---|---|---|---:|---:|---:|---:|---:|---:|---|---|---|",
        ]
    )
    for r in rows:
        lines.append(
            "| "
            + " | ".join(
                [
                    str(r.get("date")),
                    str(r.get("omlx_version")),
                    f"`{r['model']}`",
                    str(r.get("benchmark")),
                    fmt_pct(r.get("accuracy")),
                    fmt_pct(r.get("finished_accuracy")),
                    f"{r.get('correct')}/{r.get('total')}",
                    str(r.get("truncated_count") if r.get("truncated_count") is not None else "-"),
                    fmt_num(r.get("time_s")),
                    str(r.get("batch_size") or "-"),
                    "on" if r.get("thinking_used") else "off",
                    str(r.get("sampling_profile") or "-"),
                    str(r.get("notes") or "").replace("|", "/"),
                ]
            )
            + " |"
        )
    return "\n".join(lines) + "\n"


def _self_check() -> None:
    lo, hi = wilson_ci(48, 50)
    assert lo < 0.96 < hi
    assert "IQR" in fmt_stat_cell([1.0, 2.0, 3.0])
    assert fmt_stat_cell([42.0]) == "42.0 (n=1)"


def main() -> None:
    _self_check()
    rows = load_rows()
    valid = [r for r in rows if r.get("valid", True) is not False]
    invalid_count = len(rows) - len(valid)
    tp_rows = [r for r in valid if r.get("kind", "throughput") == "throughput"]
    acc_rows = [r for r in valid if r.get("kind") == "accuracy"]

    for lang, out_dir in LANG_DIRS.items():
        out_dir.mkdir(parents=True, exist_ok=True)
        (out_dir / "latest.md").write_text(build_latest(tp_rows, acc_rows, invalid_count, lang))
        (out_dir / "by-model.md").write_text(build_by_model(tp_rows, lang))
        (out_dir / "diff.md").write_text(build_diff(tp_rows, lang))
        (out_dir / "accuracy.md").write_text(build_accuracy(acc_rows, lang))

    print(
        f"done: results/*.md + docs/{{ko,ja}}/results/*.md "
        f"({len(tp_rows)} throughput, {len(acc_rows)} accuracy, {invalid_count} legacy)"
    )


if __name__ == "__main__":
    main()
