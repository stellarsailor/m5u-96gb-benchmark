> 🌐 **English** · [한국어](docs/ko/README.md) · [日本語](docs/ja/README.md)

# project-benchmark

A running diary and benchmark log of my local LLM setup on a Mac Studio (M5 Ultra, 96GB) powered by oMLX.

This repository supports **3 languages by default — English (canonical), Korean (`docs/ko/`), and Japanese (`docs/ja/`)**. All generated diaries and benchmark reports are automatically rendered in all three languages whenever `track.sh`, `bench.sh`, `accuracy.sh`, or `report.py` runs.

oMLX updates constantly and the models I keep on disk keep evolving. Every time a version bumps or a model is added/removed, I snapshot the exact stack, non-secret global settings, and model catalog with `track.sh`, and re-run standardized throughput/accuracy presets with `bench.sh` / `accuracy.sh` to track regressions and gains across versions.

## Purpose

This repository evaluates candidate local models on a single 96 GB Mac Studio and records which model is the best fit for each workload. Versioned stack changes, quantization choices, throughput, and task accuracy are recorded so model selection is based on reproducible measurements.

| Workload | Evaluation focus | Current coverage | Planned |
|---|---|---|---|
| **Coding** | Code generation and repair, long-code context | `livecodebench` (sandboxed pass@1), `humaneval`, and `mbpp` available in `accuracy.sh`; LiveCodeBench for the new Splash models and current candidates still pending | LiveCodeBench:100 on candidate models; agentic coding via an external harness (SWE-bench / Terminal-Bench) |
| **Chat / reasoning** | Knowledge, math, science, commonsense, truthfulness | `kmmlu`, `gsm8k`, `arc_challenge`, `hellaswag`, `truthfulqa`, `winogrande` at 50-sample default and 0.8.9 deep sizes (KMMLU 500, GSM8K 300, ARC/HellaSwag/WinoGrande 400, TruthfulQA 300) for all 9 current chat models; 3-run repeated throughput with median/IQR/95% CI | Ongoing 3-language reports, thinking on/off comparison, role notes in `model_notes.json` |
| **Agent** | Tool calling, multi-step task completion | Throughput and general accuracy only; no built-in agent benchmark in oMLX | External agentic harness (tool-calling tests, Terminal-Bench / SWE-bench) recorded alongside these reports |
| **Vision** | Image QA, OCR, document understanding | VLM throughput rows only; current accuracy suite is text-only | External VLM evaluation suite (MMMU, OCR/document tasks) with VLM prompts tracked separately |
| **File classification / embedding** | Embedding quality, reranker and classification accuracy | Not covered yet | Labeled local file-classification/retrieval test set and embedding/reranker model records |

Role conclusions are kept in the model notes, `results/flash-next-oq4e-vs-oq4h.md`, and the generated reports. Items listed under Planned are not yet measured.

## Mac Studio 96 GB buyer notes

This section is a historical snapshot of oMLX 0.8.6 runs on a Mac Studio M5 Ultra with 96 GB unified memory. For current oMLX 0.8.9 results and deep accuracy, see `results/latest.md`.

| Workload example | Weights | Measured peak RAM | Context tested | Throughput PP / TG (tok/s) |
|---|---:|---:|---|---|
| NemoChonk 95B-A7B (oQ4e, 1M ctx) | 57.1 GB | 56.5–59.3 GB | 1k–128k | 3,634–4,971 / 117–164 |
| Qwen3.8-Flash-Next (oQ4e, 192k ctx, PLE SSD offload) | 105.3 GB | 71.9–77.7 GB | 1k–128k | 1,985–5,200 / 102–155 |
| Qwen4-35B-A3B (oQ8e, PLE SSD offload) | 60.7 GB | 39.7 GB | 1k–32k | 1,770–7,003 / 124–223 |
| Qwen3.6-35B-A3B (oQ8e, RAM resident) | 37.8 GB | 38.6 GB | 1k–32k | 1,370–6,867 / 215–302 |

Practical findings for a 96 GB buyer:

- **One large model at a time works well.** A 57 GB model runs at 128k context with about 59 GB peak RAM; a 105 GB model runs through PLE SSD offload at about 72–78 GB peak RAM and 128k context.
- **Two large models do not co-reside.** NemoChonk (57 GB) + Qwen4-35B (60.7 GB) would need about 118 GB of weights alone. Use one large model as an exclusive slot and keep only small models resident alongside it.
- **The practical memory ceiling is around 87 GB, not 96 GB.** The wired GPU limit is 91.2 GiB and oMLX's aggressive prefill guard rejected a Flash-Next oQ4h 128k request at 87.65 GB required versus 87.34 GB allowed (0.31 GB over). Flash-Next oQ4e passes 128k at 77.7 GB peak.
- **Long context has a real cost.** The 1M context allowance on NemoChonk is configured but full 1M prefill has not been measured; Flash-Next is capped at 192k on this machine.
- **Not measured here:** 64 GB / 128 GB / 256 GB configurations, sustained power and acoustics, image-input quality, agent tool use, and embedding/reranker workloads. Treat those as open questions rather than buying evidence.

**Bottom line:** 96 GB is a good fit for running one 105 GB-class model with SSD offload or one 57 GB model with long context. If the plan requires multiple large models resident simultaneously or aggressive context beyond 128–192k on the largest models, 96 GB is a practical ceiling; verify larger configurations before buying.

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
| [results/coding-comparison.md](results/coding-comparison.md) | Coding model evaluation across six installed models (LiveCodeBench + throughput) |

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
./accuracy.sh --model Qwen3.8-Flash-Next-UD-IQ4_XS --benchmarks kmmlu:50,gsm8k:50 --batch-size 8

# 5. Regenerate all EN/KO/JA markdown reports from results.jsonl
python3 report.py

# 6. Agent harness: Terminal-Bench via Harbor (Docker) + OpenCode
./agentbench.sh --target local --model Qwen3.8-Flash-Next-oQ4e-mtp --tasks 1 --dry-run
./agentbench.sh --target local --model NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp --tasks 1
./agentbench.sh --target cloud --model deepseek-v4.1-flash
```

Agent runs need Docker and `harbor` (`uv tool install harbor`); the Docker VM needs at least 8 GB RAM, and with colima start it with `--vz-rosetta --memory 8 --cpu 4 --disk 60` because Terminal-Bench images are amd64. Results land in `jobs/` (gitignored); inspect them with `harbor view -o jobs`. `--target local` points OpenCode at the Studio oMLX gateway over Tailscale (API key read over SSH at runtime); `--target cloud` uses OpenCode Go (key read from `~/.pi/agent/auth.json`). Defaults are a 1-task, 1-sample smoke run; pass `--tasks 89 --samples 5` for the full Terminal-Bench pass.

Both `track.sh` and `bench.sh` connect to the Mac Studio over SSH (`STUDIO_SSH`, default `mac-studio`).
Throughput benchmarks always run through a local gateway wrapper (`127.0.0.1:8000/v1/bench`) for exclusive FIFO scheduling and resident-model cleanup.
The API key is consumed strictly inside the Studio shell and never lands in this repo (see [ACCESS.md](ACCESS.md)).

## Recording routine

- After an oMLX upgrade or model add/remove: run `./track.sh --note "..."`
- After an oMLX upgrade or major model/setting change: run `./bench.sh --all` (throughput baseline + novel-ko + long-ctx, then accuracy), review [results/latest.md](results/latest.md), [results/diff.md](results/diff.md), and [results/accuracy.md](results/accuracy.md), then commit
