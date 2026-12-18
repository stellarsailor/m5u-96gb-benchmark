> 🌐 **English** · [한국어](docs/ko/README.md) · [日本語](docs/ja/README.md)

# project-benchmark

A running diary and benchmark log of my local LLM setup on a Mac Studio (M5 Ultra, 96GB) powered by oMLX.

This repository supports **3 languages by default — English (canonical), Korean (`docs/ko/`), and Japanese (`docs/ja/`)**. All generated diaries and benchmark reports are automatically rendered in all three languages whenever `track.sh`, `bench.sh`, `accuracy.sh`, or `report.py` runs.

oMLX updates constantly and the models I keep on disk keep evolving. Every time a version bumps or a model is added/removed, I snapshot the exact stack, non-secret global settings, and model catalog with `track.sh`, and re-run standardized throughput/accuracy presets with `bench.sh` / `accuracy.sh` to track regressions and gains across versions.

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

## Usage

```bash
# 1. Snapshot oMLX version, MLX stack, global settings, and installed models (+ optional diary note)
./track.sh --note "Upgraded oMLX and added new quantizations"

# 2. Benchmark all installed chat/VLM models (defaults: profiles/baseline.json + profiles/novel-ko.json)
./bench.sh --all

# 3. Benchmark a single model or custom preset
./bench.sh --model Qwen3.8-Flash-Next-oQ4e-mtp
./bench.sh --model Qwen3.8-Flash-Next-oQ4e-mtp --profile profiles/long-ctx.json
./bench.sh --model Qwen4-35B-A3B-oQ8e-mtp --profile profiles/batch.json --note "concurrency check"

# 4. Run accuracy benchmarks (e.g. comparing quantizations)
./accuracy.sh --model Qwen4-35B-A3B-oQ6e-mtp --benchmarks kmmlu:50,gsm8k:50 --batch-size 8

# 5. Regenerate all EN/KO/JA markdown reports from results.jsonl
python3 report.py
```

Both `track.sh` and `bench.sh` connect to the Mac Studio over SSH (`STUDIO_SSH`, default `mac-studio`).
Throughput benchmarks always run through a local gateway wrapper (`127.0.0.1:8000/v1/bench`) for exclusive FIFO scheduling and resident-model cleanup.
The API key is consumed strictly inside the Studio shell and never lands in this repo (see [ACCESS.md](ACCESS.md)).

## Recording routine

- After an oMLX upgrade or model add/remove: run `./track.sh --note "..."`
- After an oMLX upgrade or major model/setting change: run `./bench.sh --all`, review [results/latest.md](results/latest.md) and [results/diff.md](results/diff.md), then commit
