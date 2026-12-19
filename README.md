> 🌐 **English** · [한국어](docs/ko/README.md) · [日本語](docs/ja/README.md)

# project-benchmark

A running diary and benchmark log of my local LLM setup on a Mac Studio (M5 Ultra, 96GB) powered by oMLX.

This repository supports **3 languages by default — English (canonical), Korean (`docs/ko/`), and Japanese (`docs/ja/`)**. All generated diaries and benchmark reports are automatically rendered in all three languages whenever `track.sh`, `bench.sh`, `accuracy.sh`, or `report.py` runs.

oMLX updates constantly and the models I keep on disk keep evolving. Every time a version bumps or a model is added/removed, I snapshot the exact stack, non-secret global settings, and model catalog with `track.sh`, and re-run standardized throughput/accuracy presets with `bench.sh` / `accuracy.sh` to track regressions and gains across versions.

## Purpose: a model-selection journey

This repository is a running journey to find the best local model for each job on one 96GB Mac Studio — not just a leaderboard. Every version bump, quant change, and benchmark run narrows the answer for these roles:

| Role | What we measure | Current coverage | Next steps |
|---|---|---|---|
| **Coding** | Code generation / repair, long-code context | `livecodebench` (sandboxed pass@1), `humaneval`, `mbpp` available in `accuracy.sh`; LiveCodeBench comparison queued for Flash-Next oQ4e/oQ4h and NemoChonk | Run LiveCodeBench:100 on candidate models, add SWE-bench / Terminal-Bench style agentic coding via an external harness |
| **Chat / reasoning** | Knowledge, math, science, commonsense, truthfulness | `kmmlu`, `gsm8k`, `arc_challenge`, `hellaswag`, `truthfulqa`, `winogrande` at 50-sample default, 2,300-sample deep, and thinking-mode passes | Keep 3-language deep reports, compare thinking on/off, write role notes in `model_notes.json` |
| **Agent** | Tool calling, multi-step task completion | Throughput + general accuracy only; oMLX has no built-in agent benchmark | Add an external agentic harness (tool-calling tests, Terminal-Bench / SWE-bench) and record results alongside these reports |
| **Vision** | Image QA, OCR, document understanding | VLM throughput rows only; current accuracy suite is text-only | Add an external VLM evaluation suite (e.g., MMMU, OCR/document tasks) and track VLM prompts separately |
| **File classification / embedding** | Embedding quality, reranker and classification accuracy | Not covered yet | Build a labeled local file-classification/retrieval test set and record embedding/reranker models here |

Current role conclusions live in the model notes, `results/flash-next-oq4e-vs-oq4h.md`, and the generated reports; gaps above are explicit roadmap items, not finished coverage.


## What is recorded

| File | Content |
|---|---|
| [history.md](history.md) / `history.jsonl` | Per-date diary snapshots: oMLX version & build, macOS/MLX stack, non-secret global settings, default model, full model list, automatic diffs, optional `--note` |
| [models.md](models.md) + `model_notes.json` | Installed model catalog (quant, size GB, actual ctx, runtime acceleration flags) merged with multilingual (`en`/`ko`/`ja`) role/diary notes |
| [hosts.md](hosts.md) | Machine hardware, bundled runtime stack, and global oMLX performance settings |
| `results.jsonl` | Append-only benchmark measurements (throughput + accuracy, stack, runtime flags, `tpot_ms`, `system_metrics`). Raw API payloads are archived locally in `results/raw/` (gitignored) |
| [results/latest.md](results/latest.md) | Current oMLX version leaderboard (model × context pivot table + accuracy summary + detailed metrics) |
| [results/by-model.md](results/by-model.md) | Per-model chronological time series across versions |
| [results/diff.md](results/diff.md) | Automated cross-version Δ% comparison (PP / TG / Peak GB) |
| [results/accuracy.md](results/accuracy.md) | Accuracy benchmark leaderboard & runs (`kmmlu`, `gsm8k`, etc. via `accuracy.sh`) |
| [results/flash-next-oq4e-vs-oq4h.md](results/flash-next-oq4e-vs-oq4h.md) | Side-by-side comparison: Qwen3.8-Flash-Next oQ4e vs oQ4h (throughput + deep/thinking accuracy) |

## Usage

```bash
# 1. Snapshot oMLX version, MLX stack, global settings, and installed models (+ optional diary note)
./track.sh --note "Upgraded oMLX and added new quantizations"

# 2. Benchmark all installed chat/VLM models
#    Default presets: baseline (1k/4k/32k) + novel-ko (4k) + long-ctx (64k/128k),
#    then accuracy (kmmlu:50,gsm8k:50, batch 8) for every selected model.
./bench.sh --all

# 3. Benchmark a single model or custom preset (throughput only: add --skip-accuracy)
./bench.sh --model Qwen3.8-Flash-Next-oQ4e-mtp
./bench.sh --model Qwen3.8-Flash-Next-oQ4e-mtp --profile profiles/batch.json --note "concurrency check"
./bench.sh --model NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp --skip-accuracy

# 4. Run accuracy benchmarks standalone (custom sample sizes / thinking / full datasets)
./accuracy.sh --model Qwen4-35B-A3B-oQ6e-mtp --benchmarks kmmlu:50,gsm8k:50 --batch-size 8

# 5. Regenerate all EN/KO/JA markdown reports from results.jsonl
python3 report.py
```

Both `track.sh` and `bench.sh` connect to the Mac Studio over SSH (`STUDIO_SSH`, default `mac-studio`).
Throughput benchmarks always run through a local gateway wrapper (`127.0.0.1:8000/v1/bench`) for exclusive FIFO scheduling and resident-model cleanup.
The API key is consumed strictly inside the Studio shell and never lands in this repo (see [ACCESS.md](ACCESS.md)).

## Recording routine

- After an oMLX upgrade or model add/remove: run `./track.sh --note "..."`
- After an oMLX upgrade or major model/setting change: run `./bench.sh --all` (throughput baseline + novel-ko + long-ctx, then accuracy), review [results/latest.md](results/latest.md), [results/diff.md](results/diff.md), and [results/accuracy.md](results/accuracy.md), then commit
