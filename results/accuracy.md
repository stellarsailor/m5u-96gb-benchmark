> 🌐 **English** · [한국어](../docs/ko/results/accuracy.md) · [日本語](../docs/ja/results/accuracy.md)

# Accuracy Benchmark Results

## Summary — oMLX 0.8.6

| model | quant | size GB | flags | gsm8k | kmmlu |
|---|---|---:|---|---|---|
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | oQ4e-mtp | 57.1 | MTP | **98.0%** (49/50) | **90.0%** (45/50) |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | oQ4e-mtp | 105.3 | MTP, PLE-SSD, A8 | **92.0%** (46/50) | **56.0%** (28/50) |
| `Qwen3.8-Flash-Next-oQ4h-mtp` | oQ4 | 105.2 | MTP, PLE-SSD | **94.0%** (47/50) | **58.0%** (29/50) |

> Note: Sampled runs (e.g. `n=50`) are intended for coarse quantization comparison; treat small 1–2 question differences as within sampling variance.

## All Accuracy Runs

| date | version | model | benchmark | accuracy | finished acc | correct/total | truncated | time s | batch | thinking | sampling | notes |
|---|---|---|---|---:|---:|---:|---:|---:|---:|---|---|---|
| 2026-12-18 | 0.8.5 | `Qwen4-35B-A3B-oQ8e-mtp` | gsm8k | 92.0% | 92.0% | 46/50 | 0 | 42.3 | 8 | off | deterministic | Qwen4 quant comparison (oQ4e/oQ6e/oQ8e) |
| 2026-12-18 | 0.8.5 | `Qwen4-35B-A3B-oQ8e-mtp` | kmmlu | 64.0% | 65.2% | 32/50 | 4 | 19.6 | 8 | off | deterministic | Qwen4 quant comparison (oQ4e/oQ6e/oQ8e) |
| 2026-12-18 | 0.8.5 | `Qwen4-35B-A3B-oQ4e-mtp` | gsm8k | 94.0% | 94.0% | 47/50 | 0 | 48.3 | 8 | off | deterministic | Qwen4 quant comparison (oQ4e/oQ6e/oQ8e) |
| 2026-12-18 | 0.8.5 | `Qwen4-35B-A3B-oQ4e-mtp` | kmmlu | 56.0% | 57.1% | 28/50 | 1 | 18.6 | 8 | off | deterministic | Qwen4 quant comparison (oQ4e/oQ6e/oQ8e) |
| 2026-12-18 | 0.8.5 | `Qwen4-35B-A3B-oQ6e-mtp` | gsm8k | 96.0% | 96.0% | 48/50 | 0 | 41.8 | 8 | off | deterministic | Qwen4 quant comparison (oQ4e/oQ6e/oQ8e) |
| 2026-12-18 | 0.8.5 | `Qwen4-35B-A3B-oQ6e-mtp` | kmmlu | 64.0% | 63.8% | 32/50 | 3 | 21.6 | 8 | off | deterministic | Qwen4 quant comparison (oQ4e/oQ6e/oQ8e) |
| 2026-12-18 | 0.8.6 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | gsm8k | 98.0% | 98.0% | 49/50 | 1 | 166.4 | 8 | on | deterministic | oMLX 0.8.6 NemoChonk long-context + accuracy |
| 2026-12-18 | 0.8.6 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | kmmlu | 90.0% | 89.6% | 45/50 | 2 | 354.5 | 8 | on | deterministic | oMLX 0.8.6 NemoChonk long-context + accuracy |
| 2026-12-18 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4e-mtp` | gsm8k | 92.0% | 97.9% | 46/50 | 3 | 68.9 | 8 | off | deterministic | oMLX 0.8.6 Flash-Next oQ4e vs oQ4h comparison |
| 2026-12-18 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4e-mtp` | kmmlu | 56.0% | 56.2% | 28/50 | 2 | 18.5 | 8 | off | deterministic | oMLX 0.8.6 Flash-Next oQ4e vs oQ4h comparison |
| 2026-12-18 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4h-mtp` | gsm8k | 94.0% | 97.9% | 47/50 | 2 | 81.2 | 8 | off | deterministic | oMLX 0.8.6 Flash-Next oQ4e vs oQ4h comparison (clean rerun) |
| 2026-12-18 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4h-mtp` | kmmlu | 58.0% | 58.0% | 29/50 | 0 | 12.6 | 8 | off | deterministic | oMLX 0.8.6 Flash-Next oQ4e vs oQ4h comparison (clean rerun) |
