# project-benchmark plan

Measure local model (oMLX on Mac Studio M5 Ultra) performance consistently, and record
per-version, per-model history and throughput stats in this repo.

**Goal (confirmed 2026-12-05): a public usage history & benchmark diary.** Stack oMLX updates,
MLX runtime stack changes, model churn, and standardized benchmark numbers chronologically.
Core diary: `track.sh` (`history.md`, `models.md`); benchmark engine: `bench.sh` + `report.py`
(`results/latest.md`, `results/by-model.md`, `results/diff.md`).

**Extended purpose (2026-12-19): role-based model evaluation.** Select the best local model per
workload (coding, chat/reasoning, agent/tool use, vision, file classification/embedding) on one
96GB Mac Studio. Coverage and gaps are tracked in the README table; role conclusions live in model
notes and side-by-side comparison pages (starting with `results/flash-next-oq4e-vs-oq4h.md`).

## Architecture

- **Measurement**: oMLX built-in throughput benchmark via a local gateway wrapper (`POST /v1/bench`), guaranteeing exclusive FIFO execution and resident-model eviction before each run.
- **History & Catalog**: `track.sh` — snapshots oMLX version/build, macOS/MLX stack, default model, and full model catalog (`/v1/models` + `/admin/api/models`) → appends to `history.jsonl` and regenerates `history.md` + `models.md` (merging qualitative notes from `model_notes.json`).
- **Presets (`profiles/`)**: Model-agnostic JSON presets (`baseline.json`, `novel-ko.json`, `long-ctx.json`, `batch.json`) executed via `./bench.sh --all` or `./bench.sh --model <id>`.
- **Records**:
  - `results.jsonl`: append-only normalized rows with `valid`, `timestamp`, `bench_id`, `stack`, `model_size_gb`, actual runtime `ctx`, acceleration `flags` (`mtp`, `ple_ssd_offload`, `turboquant_kv`, `ane_prefill`, `a8_prefill`, `activation_fp16`), `tpot_ms`, and `system_metrics`.
  - `results/raw/<date>_<bench_id>.json`: local-only raw API payload archives (gitignored to keep repo lean).
  - `report.py`: generates `results/latest.md` (pivot leaderboard + accuracy summary + detailed metrics with `phys GB`/`GPU%`/`therm`), `results/by-model.md`, `results/diff.md`, and `results/accuracy.md`.
- **Specs & i18n (EN / KO / JA default)**:
  - Canonical English docs/reports live at repo root (`README.md`, `hosts.md`, `models.md`, `history.md`, `results/*.md`).
  - Korean (`docs/ko/`) and Japanese (`docs/ja/`) mirrors are supported by default; `track.sh` and `report.py` auto-generate all 3 languages together, merging localized `en`/`ko`/`ja` notes from `model_notes.json`.

## Measurement API

| Endpoint | Purpose |
|---|---|
| `POST http://127.0.0.1:8000/v1/bench` | Gateway wrapper around `/admin/api/bench/start` + poll + resident-model cleanup |
| `GET /admin/api/models` | Live model metadata, estimated size, and acceleration flags |
| `GET /v1/models` | Model list and `max_model_len` |
| `/admin/api/bench/context/...` | Long-context bench (future option) |
| `/admin/api/bench/accuracy/...` | Accuracy queue (CMMLU, MMLU, GSM8K — future option) |

### Bench parameters (fixed allowlist; anything else → 400)

- `prompt_lengths`: 1024 / 4096 / 8192 / 16384 / 32768 / 65536 / 131072 / 200000
- `batch_sizes`: 2 / 4 / 8
- `generation_length`: pinned to `128` for leaderboard and cross-version comparison
- `context_profile`: `code_python` / `code_mixed` / `novel_ko` / `novel_en` / `novel_ja`

## Standard preset matrix

| Preset | Profile | Prompt lengths | Gen len |
|---|---|---|---|
| `profiles/baseline.json` | `code_python` | 1024, 4096, 32768 | 128 |
| `profiles/novel-ko.json` | `novel_ko` | 4096 | 128 |
| `profiles/long-ctx.json` (default) | `code_python` | 65536, 131072 | 128 |
| `profiles/batch.json` (optional) | `code_python` | 4096 (batch 2, 4) | 128 |

Default `./bench.sh --all` / `--model` suite runs baseline + novel-ko + long-ctx, then
`accuracy.sh` (kmmlu:50, gsm8k:50, batch 8, deterministic) for each selected model.
Use `--skip-accuracy` for throughput-only runs.

## Checklist

- [x] `bench.sh` with `--all`, `--model`, `--profile`, `--note`, `--skip-accuracy`, plus legacy scenario compatibility; default suite includes long-ctx and accuracy
- [x] Auto-capture runtime stack (`omlx_build`, `macos`, `mlx`, `mlx_lm`, `mlx_vlm`) and model acceleration flags (`mtp`, `ple_ssd_offload`, `turboquant_kv`, `ane_prefill`, `a8_prefill`)
- [x] Archive raw responses in `results/raw/`
- [x] `report.py` generating `results/latest.md` (leaderboard pivot), `results/by-model.md`, and `results/diff.md`
- [x] `track.sh` generating `history.jsonl`, `history.md`, and `models.md` (merged with `model_notes.json`)
- [x] `hosts.md` hardware/stack reference
- [x] Mark early schema-verification/contaminated runs (`valid: false`) while preserving audit history
- [x] `accuracy.sh` wrapper around `/admin/api/bench/accuracy` with idle wait & `results/accuracy.md` report
- [x] Non-secret global oMLX performance settings snapshot in `track.sh` (`history.jsonl` / `history.md`)
- [x] Surface `system_metrics` (`phys GB`, `GPU%`, `thermal`) in markdown reports
- [x] Default 3-language i18n (`en` root, `docs/ko/`, `docs/ja/`) with auto-generated reports and language switchers
- [ ] Optional: multi-run median mode (`--runs 3`) for variance tracking on noisy short prompts

## Role-based evaluation roadmap

- [x] Chat/reasoning: kmmlu, gsm8k, arc_challenge, hellaswag, truthfulqa, winogrande (50 default, 2,300 deep, 300 thinking)
- [ ] Coding: LiveCodeBench:100 comparison for Flash-Next oQ4e/oQ4h + NemoChonk (queued), then HumanEval/MBPP as needed
- [ ] Agent: external tool-calling / Terminal-Bench / SWE-bench style harness
  - [x] Harbor + Terminal-Bench 2.1 setup via `agentbench.sh` (OpenCode harness; local oMLX and OpenCode Go targets)
  - [ ] Record Terminal-Bench results and compare local models vs OpenCode Go
- [ ] Vision: external VLM image QA / OCR / document suite
- [ ] File classification / embedding: labeled local file-classification and retrieval test set
- [ ] Write role recommendations (coding, chat, agent, vision, classification) in `model_notes.json` and comparison pages
- [x] Buyer-oriented hardware summary in README (measured 96GB workload envelope and limits)
