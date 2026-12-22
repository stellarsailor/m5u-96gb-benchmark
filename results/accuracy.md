> 🌐 **English** · [한국어](../docs/ko/results/accuracy.md) · [日本語](../docs/ja/results/accuracy.md)

# Accuracy Benchmark Results

## Summary — best available result per model

| model | quant | size GB | flags | arc_challenge | gsm8k | hellaswag | kmmlu | livecodebench | truthfulqa | winogrande |
|---|---|---:|---|---|---|---|---|---|---|---|
| `Inkling-2-Mini-oQ4e-mtp` | oQ4e-mtp | 16.5 | MTP | - | **96.0%** (48/50) | - | **72.0%** (36/50) | **73.0%** (73/100) | - | - |
| `Muse-Glimmer-1.5-30B-MLX-4bit` | 4bit | 17.0 | no-MTP, A8 | - | **98.0%** (49/50) | - | **86.0%** (43/50) | - | - | - |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | oQ4e-mtp | 57.1 | MTP | **97.0%** (388/400) | **98.0%** (294/300) | **86.5%** (346/400) | **80.0%** (400/500) | **87.0%** (87/100) | **87.0%** (261/300) | **85.0%** (340/400) |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | oQ8e-mtp | 37.8 | MTP | - | **94.0%** (47/50) | - | **60.0%** (30/50) | - | - | - |
| `Qwen3.8-27B-oQ8e-mtp` | oQ8e-mtp | 29.3 | MTP, A8 | - | **92.0%** (46/50) | - | **60.0%** (30/50) | **85.0%** (85/100) | - | - |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | oQ4e-mtp | 105.3 | MTP, PLE-SSD, A8 | **97.5%** (390/400) | **94.0%** (282/300) | **94.2%** (377/400) | **65.4%** (327/500) | **86.0%** (86/100) | **94.3%** (283/300) | **90.2%** (361/400) |
| `Qwen3.8-Flash-Next-oQ4h-mtp` | oQ4h-mtp | 105.2 | MTP, PLE-SSD | **97.5%** (390/400) | **94.0%** (282/300) | **94.8%** (379/400) | **67.0%** (335/500) | **89.0%** (89/100) | **95.3%** (286/300) | **89.5%** (358/400) |
| `Qwen4-35B-A3B-oQ4e-mtp` | oQ4e-mtp | 34.4 | MTP, PLE-SSD, A8 | - | **94.0%** (47/50) | - | **56.0%** (28/50) | - | - | - |
| `Qwen4-35B-A3B-oQ6e-mtp` | oQ6e-mtp | 47.6 | MTP, PLE-SSD, A8 | - | **96.0%** (48/50) | - | **64.0%** (32/50) | - | - | - |
| `Qwen4-35B-A3B-oQ8e-mtp` | oQ8e-mtp | 60.7 | MTP, PLE-SSD, A8 | - | **94.0%** (47/50) | - | **62.0%** (31/50) | **63.0%** (63/100) | - | - |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | oQ8e-mtp | 28.2 | MTP | - | **96.0%** (48/50) | - | **72.0%** (36/50) | - | - | - |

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
| 2026-12-18 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4e-mtp` | arc_challenge | 97.5% | 97.5% | 390/400 | 0 | 108.2 | 8 | off | deterministic | deep accuracy comparison oQ4e vs oQ4h (kmmlu:500,gsm8k:300,arc_challenge:400,hellaswag:400,truthfulqa:300,winogrande:400) |
| 2026-12-18 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4e-mtp` | gsm8k | 94.0% | 97.2% | 282/300 | 11 | 426.6 | 8 | off | deterministic | deep accuracy comparison oQ4e vs oQ4h (kmmlu:500,gsm8k:300,arc_challenge:400,hellaswag:400,truthfulqa:300,winogrande:400) |
| 2026-12-18 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4e-mtp` | hellaswag | 94.2% | 94.2% | 377/400 | 0 | 131.6 | 8 | off | deterministic | deep accuracy comparison oQ4e vs oQ4h (kmmlu:500,gsm8k:300,arc_challenge:400,hellaswag:400,truthfulqa:300,winogrande:400) |
| 2026-12-18 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4e-mtp` | kmmlu | 65.4% | 66.4% | 327/500 | 9 | 146.5 | 8 | off | deterministic | deep accuracy comparison oQ4e vs oQ4h (kmmlu:500,gsm8k:300,arc_challenge:400,hellaswag:400,truthfulqa:300,winogrande:400) |
| 2026-12-18 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4e-mtp` | truthfulqa | 94.3% | 94.3% | 283/300 | 0 | 89.7 | 8 | off | deterministic | deep accuracy comparison oQ4e vs oQ4h (kmmlu:500,gsm8k:300,arc_challenge:400,hellaswag:400,truthfulqa:300,winogrande:400) |
| 2026-12-18 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4e-mtp` | winogrande | 90.2% | 90.2% | 361/400 | 0 | 94.9 | 8 | off | deterministic | deep accuracy comparison oQ4e vs oQ4h (kmmlu:500,gsm8k:300,arc_challenge:400,hellaswag:400,truthfulqa:300,winogrande:400) |
| 2026-12-18 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4h-mtp` | arc_challenge | 97.5% | 97.5% | 390/400 | 0 | 103.6 | 8 | off | deterministic | deep accuracy comparison oQ4e vs oQ4h (kmmlu:500,gsm8k:300,arc_challenge:400,hellaswag:400,truthfulqa:300,winogrande:400) |
| 2026-12-18 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4h-mtp` | gsm8k | 94.0% | 98.3% | 282/300 | 13 | 507.9 | 8 | off | deterministic | deep accuracy comparison oQ4e vs oQ4h (kmmlu:500,gsm8k:300,arc_challenge:400,hellaswag:400,truthfulqa:300,winogrande:400) |
| 2026-12-18 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4h-mtp` | hellaswag | 94.8% | 94.8% | 379/400 | 0 | 137.0 | 8 | off | deterministic | deep accuracy comparison oQ4e vs oQ4h (kmmlu:500,gsm8k:300,arc_challenge:400,hellaswag:400,truthfulqa:300,winogrande:400) |
| 2026-12-18 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4h-mtp` | kmmlu | 67.0% | 67.5% | 335/500 | 4 | 142.4 | 8 | off | deterministic | deep accuracy comparison oQ4e vs oQ4h (kmmlu:500,gsm8k:300,arc_challenge:400,hellaswag:400,truthfulqa:300,winogrande:400) |
| 2026-12-18 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4h-mtp` | truthfulqa | 95.3% | 95.3% | 286/300 | 0 | 81.1 | 8 | off | deterministic | deep accuracy comparison oQ4e vs oQ4h (kmmlu:500,gsm8k:300,arc_challenge:400,hellaswag:400,truthfulqa:300,winogrande:400) |
| 2026-12-18 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4h-mtp` | winogrande | 89.5% | 89.5% | 358/400 | 0 | 92.6 | 8 | off | deterministic | deep accuracy comparison oQ4e vs oQ4h (kmmlu:500,gsm8k:300,arc_challenge:400,hellaswag:400,truthfulqa:300,winogrande:400) |
| 2026-12-18 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4e-mtp` | arc_challenge | 92.0% | 92.0% | 46/50 | 0 | 47.0 | 8 | on | deterministic | thinking accuracy test oQ4e vs oQ4h (kmmlu:100,gsm8k:100,arc_challenge:50,truthfulqa:50, thinking=on) |
| 2026-12-18 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4e-mtp` | gsm8k | 98.0% | 98.0% | 98/100 | 0 | 241.2 | 8 | on | deterministic | thinking accuracy test oQ4e vs oQ4h (kmmlu:100,gsm8k:100,arc_challenge:50,truthfulqa:50, thinking=on) |
| 2026-12-18 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4e-mtp` | kmmlu | 75.0% | 87.6% | 75/100 | 19 | 1295.8 | 8 | on | deterministic | thinking accuracy test oQ4e vs oQ4h (kmmlu:100,gsm8k:100,arc_challenge:50,truthfulqa:50, thinking=on) |
| 2026-12-18 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4e-mtp` | truthfulqa | 96.0% | 95.9% | 48/50 | 1 | 170.8 | 8 | on | deterministic | thinking accuracy test oQ4e vs oQ4h (kmmlu:100,gsm8k:100,arc_challenge:50,truthfulqa:50, thinking=on) |
| 2026-12-18 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4h-mtp` | arc_challenge | 92.0% | 92.0% | 46/50 | 0 | 104.6 | 8 | on | deterministic | thinking accuracy test oQ4e vs oQ4h (kmmlu:100,gsm8k:100,arc_challenge:50,truthfulqa:50, thinking=on) |
| 2026-12-18 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4h-mtp` | gsm8k | 96.0% | 96.0% | 96/100 | 0 | 324.6 | 8 | on | deterministic | thinking accuracy test oQ4e vs oQ4h (kmmlu:100,gsm8k:100,arc_challenge:50,truthfulqa:50, thinking=on) |
| 2026-12-18 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4h-mtp` | kmmlu | 74.0% | 79.1% | 74/100 | 9 | 1175.2 | 8 | on | deterministic | thinking accuracy test oQ4e vs oQ4h (kmmlu:100,gsm8k:100,arc_challenge:50,truthfulqa:50, thinking=on) |
| 2026-12-18 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4h-mtp` | truthfulqa | 94.0% | 95.9% | 47/50 | 1 | 209.3 | 8 | on | deterministic | thinking accuracy test oQ4e vs oQ4h (kmmlu:100,gsm8k:100,arc_challenge:50,truthfulqa:50, thinking=on) |
| 2026-12-19 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4e-mtp` | livecodebench | 86.0% | 87.8% | 86/100 | 2 | 947.5 | 8 | off | deterministic | LiveCodeBench comparison (livecodebench:100, thinking=off) |
| 2026-12-19 | 0.8.6 | `Qwen3.8-Flash-Next-oQ4h-mtp` | livecodebench | 89.0% | 89.8% | 89/100 | 2 | 1056.8 | 8 | off | deterministic | LiveCodeBench comparison (livecodebench:100, thinking=off) |
| 2026-12-19 | 0.8.6 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | livecodebench | 87.0% | 91.6% | 87/100 | 5 | 1583.7 | 8 | off | deterministic | LiveCodeBench comparison (livecodebench:100, thinking=off) |
| 2026-12-19 | 0.8.6 | `Qwen4-35B-A3B-oQ8e-mtp` | livecodebench | 63.0% | 63.6% | 63/100 | 1 | 342.6 | 8 | off | deterministic | LiveCodeBench comparison (livecodebench:100, thinking=off) |
| 2026-12-19 | 0.8.6 | `Qwen3.8-27B-oQ8e-mtp` | livecodebench | 85.0% | 85.9% | 85/100 | 1 | 1691.4 | 8 | off | deterministic | LiveCodeBench comparison (livecodebench:100, thinking=off) |
| 2026-12-19 | 0.8.6 | `Inkling-2-Mini-oQ4e-mtp` | livecodebench | 73.0% | 100.0% | 73/100 | 27 | 3472.0 | 8 | off | deterministic | LiveCodeBench comparison (livecodebench:100, thinking=off) |
| 2026-12-19 | 0.8.6 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | kmmlu | 80.0% | 81.9% | 400/500 | 24 | 3509.8 | 8 | on | deterministic | NemoChonk deep accuracy (kmmlu:500, thinking=0 request; Nemo low-effort reasoning) |
| 2026-12-19 | 0.8.6 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | gsm8k | 98.0% | 98.0% | 294/300 | 0 | 731.8 | 8 | on | deterministic | NemoChonk deep accuracy (gsm8k:300, thinking=0 request; Nemo low-effort reasoning) |
| 2026-12-19 | 0.8.6 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | arc_challenge | 97.0% | 97.0% | 388/400 | 0 | 254.0 | 8 | on | deterministic | NemoChonk deep accuracy (arc_challenge:400, thinking=0 request; Nemo low-effort reasoning) |
| 2026-12-19 | 0.8.6 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | hellaswag | 86.5% | 86.7% | 346/400 | 1 | 759.1 | 8 | on | deterministic | NemoChonk deep accuracy (hellaswag:400, thinking=0; Nemo low-effort reasoning) |
| 2026-12-19 | 0.8.6 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | truthfulqa | 87.0% | 87.2% | 261/300 | 2 | 958.6 | 8 | on | deterministic | NemoChonk deep accuracy (truthfulqa:300, thinking=0; Nemo low-effort reasoning) |
| 2026-12-19 | 0.8.6 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | winogrande | 85.0% | 85.0% | 340/400 | 1 | 617.4 | 8 | on | deterministic | NemoChonk deep accuracy (winogrande:400, thinking=0; Nemo low-effort reasoning) |
| 2026-12-19 | 0.8.6 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | kmmlu | 79.0% | 81.5% | 79/100 | 8 | 897.0 | 8 | on | deterministic | NemoChonk deep accuracy (kmmlu:100, thinking=1 (thinking budget off; Nemo low-effort reasoning) |
| 2026-12-19 | 0.8.6 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | gsm8k | 94.0% | 95.0% | 94/100 | 1 | 322.8 | 8 | on | deterministic | NemoChonk deep accuracy (gsm8k:100, thinking=1 (thinking budget off; Nemo low-effort reasoning) |
| 2026-12-19 | 0.8.6 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | arc_challenge | 96.0% | 96.0% | 48/50 | 0 | 31.0 | 8 | on | deterministic | NemoChonk deep accuracy (arc_challenge:50, thinking=1 (thinking budget off; Nemo low-effort reasoning) |
| 2026-12-19 | 0.8.6 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | truthfulqa | 80.0% | 80.0% | 40/50 | 0 | 169.4 | 8 | on | deterministic | NemoChonk deep accuracy (truthfulqa:50, thinking=1 (thinking budget off; Nemo low-effort reasoning) |
| 2026-12-22 | 0.8.8 | `Muse-Glimmer-1.5-30B-MLX-4bit` | kmmlu | 82.0% | 85.4% | 41/50 | 2 | 852.1 | 8 | on | deterministic | 0.8.8 Muse Glimmer 1.5 baseline accuracy; checkpoint: mlx-community 19.1GB; checkpoint: mlx-community-19.1GB |
| 2026-12-22 | 0.8.8 | `Muse-Glimmer-1.5-30B-MLX-4bit` | gsm8k | 98.0% | 98.0% | 49/50 | 0 | 965.9 | 8 | on | deterministic | 0.8.8 Muse Glimmer 1.5 lmstudio-community 17.0GB accuracy; checkpoint: lmstudio-community 17.0GB; checkpoint: lmstudio-community-17.0GB |
| 2026-12-22 | 0.8.8 | `Muse-Glimmer-1.5-30B-MLX-4bit` | kmmlu | 86.0% | 87.8% | 43/50 | 1 | 1515.6 | 8 | on | deterministic | 0.8.8 Muse Glimmer 1.5 lmstudio-community 17.0GB accuracy; checkpoint: lmstudio-community 17.0GB; checkpoint: lmstudio-community-17.0GB |
| 2026-12-22 | 0.8.8 | `Inkling-2-Mini-oQ4e-mtp` | gsm8k | 96.0% | 96.0% | 48/50 | 0 | 201.1 | 8 | on | deterministic | oMLX 0.8.8 accuracy kmmlu:50 gsm8k:50 |
| 2026-12-22 | 0.8.8 | `Inkling-2-Mini-oQ4e-mtp` | kmmlu | 72.0% | 97.3% | 36/50 | 13 | 652.7 | 8 | on | deterministic | oMLX 0.8.8 accuracy kmmlu:50 gsm8k:50 |
| 2026-12-22 | 0.8.8 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | gsm8k | 98.0% | 98.0% | 49/50 | 0 | 86.0 | 8 | on | deterministic | oMLX 0.8.8 accuracy kmmlu:50 gsm8k:50 |
| 2026-12-22 | 0.8.8 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | kmmlu | 86.0% | 89.4% | 43/50 | 3 | 202.6 | 8 | on | deterministic | oMLX 0.8.8 accuracy kmmlu:50 gsm8k:50 |
| 2026-12-22 | 0.8.8 | `Qwen3.6-35B-A3B-oQ8e-mtp` | gsm8k | 94.0% | 95.9% | 47/50 | 1 | 43.1 | 8 | off | deterministic | oMLX 0.8.8 accuracy kmmlu:50 gsm8k:50 |
| 2026-12-22 | 0.8.8 | `Qwen3.6-35B-A3B-oQ8e-mtp` | kmmlu | 60.0% | 60.0% | 30/50 | 0 | 10.2 | 8 | off | deterministic | oMLX 0.8.8 accuracy kmmlu:50 gsm8k:50 |
| 2026-12-22 | 0.8.8 | `Qwen3.8-Flash-Next-oQ4e-mtp` | gsm8k | 92.0% | 95.8% | 46/50 | 2 | 58.3 | 8 | off | deterministic | oMLX 0.8.8 accuracy kmmlu:50 gsm8k:50 |
| 2026-12-22 | 0.8.8 | `Qwen3.8-Flash-Next-oQ4e-mtp` | kmmlu | 46.0% | 56.1% | 23/50 | 1 | 13.4 | 8 | off | deterministic | oMLX 0.8.8 accuracy kmmlu:50 gsm8k:50 |
| 2026-12-22 | 0.8.8 | `Qwen4-35B-A3B-oQ8e-mtp` | gsm8k | 94.0% | 94.0% | 47/50 | 0 | 33.4 | 8 | off | deterministic | oMLX 0.8.8 accuracy kmmlu:50 gsm8k:50 |
| 2026-12-22 | 0.8.8 | `Qwen4-35B-A3B-oQ8e-mtp` | kmmlu | 62.0% | 65.9% | 31/50 | 6 | 26.0 | 8 | off | deterministic | oMLX 0.8.8 accuracy kmmlu:50 gsm8k:50 |
| 2026-12-22 | 0.8.8 | `gemma-4-26B-A4B-it-oQ8e-mtp` | gsm8k | 96.0% | 98.0% | 48/50 | 1 | 49.4 | 8 | off | deterministic | oMLX 0.8.8 accuracy kmmlu:50 gsm8k:50 |
| 2026-12-22 | 0.8.8 | `gemma-4-26B-A4B-it-oQ8e-mtp` | kmmlu | 72.0% | 72.0% | 36/50 | 0 | 19.7 | 8 | off | deterministic | oMLX 0.8.8 accuracy kmmlu:50 gsm8k:50 |
| 2026-12-22 | 0.8.8 | `Qwen3.8-27B-oQ8e-mtp` | gsm8k | 92.0% | 97.9% | 46/50 | 3 | 113.2 | 8 | off | deterministic | oMLX 0.8.8 accuracy kmmlu:50 gsm8k:50 |
| 2026-12-22 | 0.8.8 | `Qwen3.8-27B-oQ8e-mtp` | kmmlu | 60.0% | 60.0% | 30/50 | 0 | 17.3 | 8 | off | deterministic | oMLX 0.8.8 accuracy kmmlu:50 gsm8k:50 |
