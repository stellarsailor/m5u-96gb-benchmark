> 🌐 [English](../../../results/accuracy.md) · **한국어** · [日本語](../../ja/results/accuracy.md)

# 정확도 벤치마크 결과

## 요약 — 모델별 최적 결과

| model | quant | size GB | flags | arc_challenge | gsm8k | hellaswag | kmmlu | livecodebench | truthfulqa | winogrande |
|---|---|---:|---|---|---|---|---|---|---|---|
| `Inkling-2-Mini-UD-Q8_K_XL` | Q8_K_XL | 21.9 | no-MTP | **95.0%** (380/400; 95% CI 92.4–96.7%) | **97.7%** (293/300; 95% CI 95.3–98.9%) | **85.2%** (341/400; 95% CI 81.4–88.4%) | **64.4%** (322/500; 95% CI 60.1–68.5%) | - | **77.7%** (233/300; 95% CI 72.6–82.0%) | **86.0%** (344/400; 95% CI 82.3–89.1%) |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | oQ4e-mtp | 57.1 | MTP | **96.0%** (384/400; 95% CI 93.6–97.5%) | **98.3%** (295/300; 95% CI 96.2–99.3%) | **86.5%** (346/400; 95% CI 82.8–89.5%) | **81.4%** (407/500; 95% CI 77.8–84.6%) | **87.0%** (87/100; 95% CI 79.0–92.2%) | **87.3%** (262/300; 95% CI 83.1–90.6%) | **85.0%** (340/400; 95% CI 81.2–88.2%) |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | oQ8e-mtp | 37.8 | MTP | **93.8%** (375/400; 95% CI 90.9–95.7%) | **93.3%** (280/300; 95% CI 89.9–95.6%) | **93.0%** (372/400; 95% CI 90.1–95.1%) | **62.6%** (313/500; 95% CI 58.3–66.7%) | - | **89.0%** (267/300; 95% CI 85.0–92.1%) | **81.0%** (324/400; 95% CI 76.9–84.5%) |
| `Qwen3.8-27B-oQ8e-mtp` | oQ8e-mtp | 29.3 | MTP, A8 | **94.8%** (379/400; 95% CI 92.1–96.5%) | **93.0%** (279/300; 95% CI 89.5–95.4%) | **93.5%** (374/400; 95% CI 90.6–95.5%) | **64.2%** (321/500; 95% CI 59.9–68.3%) | **85.0%** (85/100; 95% CI 76.7–90.7%) | **86.7%** (260/300; 95% CI 82.4–90.1%) | **81.0%** (324/400; 95% CI 76.9–84.5%) |
| `Qwen3.8-Flash-Next-UD-IQ4_XS` | Q4_XS | 88.1 | no-MTP | **97.2%** (389/400; 95% CI 95.1–98.5%) | **94.0%** (282/300; 95% CI 90.7–96.2%) | **94.2%** (377/400; 95% CI 91.5–96.1%) | **67.4%** (337/500; 95% CI 63.2–71.4%) | - | **94.3%** (283/300; 95% CI 91.1–96.4%) | **88.2%** (353/400; 95% CI 84.7–91.0%) |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | oQ4e-mtp | 105.3 | MTP, PLE-SSD, A8 | **97.2%** (389/400; 95% CI 95.1–98.5%) | **94.3%** (283/300; 95% CI 91.1–96.4%) | **94.5%** (378/400; 95% CI 91.8–96.3%) | **65.4%** (327/500; 95% CI 61.1–69.4%) | **86.0%** (86/100; 95% CI 77.9–91.5%) | **95.0%** (285/300; 95% CI 91.9–96.9%) | **90.2%** (361/400; 95% CI 86.9–92.8%) |
| `Qwen4-35B-A3B-oQ8e-mtp` | oQ8e-mtp | 60.7 | MTP, PLE-SSD, A8 | **86.8%** (347/400; 95% CI 83.1–89.7%) | **95.3%** (286/300; 95% CI 92.3–97.2%) | **93.2%** (373/400; 95% CI 90.4–95.3%) | **61.6%** (308/500; 95% CI 57.3–65.8%) | **63.0%** (63/100; 95% CI 53.2–71.8%) | **79.0%** (237/300; 95% CI 74.0–83.2%) | **76.5%** (306/400; 95% CI 72.1–80.4%) |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | oQ8e-mtp | 28.2 | MTP | **95.5%** (382/400; 95% CI 93.0–97.1%) | **95.3%** (286/300; 95% CI 92.3–97.2%) | **87.0%** (348/400; 95% CI 83.3–89.9%) | **67.2%** (336/500; 95% CI 63.0–71.2%) | - | **87.7%** (263/300; 95% CI 83.5–90.9%) | **77.8%** (311/400; 95% CI 73.4–81.6%) |
| `muse-glimmer-1.5-splash` | Q8_0 | 29.5 | no-MTP | **96.2%** (385/400; 95% CI 93.9–97.7%) | **98.3%** (295/300; 95% CI 96.2–99.3%) | **92.5%** (370/400; 95% CI 89.5–94.7%) | **83.0%** (415/500; 95% CI 79.5–86.0%) | - | **94.7%** (284/300; 95% CI 91.5–96.7%) | **96.2%** (385/400; 95% CI 93.9–97.7%) |

> 참고: 요약 표는 현재 모델 카탈로그로 한정하며 모델/벤치마크별 가장 큰 표본을 고르고 oMLX 버전이 다른 과거 실행을 합칠 수 있으니 버전과 날짜는 전체 정확도 실행 표에서 확인하세요. 삭제된 과거 모델은 전체 정확도 실행 표에만 남아 있어요. 각 셀의 괄호 안은 95% Wilson 신뢰구간이에요. 샘플 실행(예: `n=50`)은 양자화 간 큰 경향 비교용이며, 1~2문항 차이는 표본 오차 범위로 해석하세요.

## 전체 정확도 실행 기록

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
| 2026-12-23 | 0.8.9 | `Qwen3.6-35B-A3B-oQ8e-mtp` | gsm8k | 96.0% | 96.0% | 48/50 | 0 | 33.1 | 8 | off | deterministic | oMLX 0.8.9 accuracy fill-in kmmlu:50 gsm8k:50 |
| 2026-12-23 | 0.8.9 | `Qwen3.6-35B-A3B-oQ8e-mtp` | kmmlu | 58.0% | 58.0% | 29/50 | 0 | 5.3 | 8 | off | deterministic | oMLX 0.8.9 accuracy fill-in kmmlu:50 gsm8k:50 |
| 2026-12-23 | 0.8.9 | `Qwen3.8-27B-oQ8e-mtp` | gsm8k | 92.0% | 97.9% | 46/50 | 3 | 95.6 | 8 | off | deterministic | oMLX 0.8.9 accuracy fill-in kmmlu:50 gsm8k:50 |
| 2026-12-23 | 0.8.9 | `Qwen3.8-27B-oQ8e-mtp` | kmmlu | 60.0% | 60.0% | 30/50 | 0 | 19.3 | 8 | off | deterministic | oMLX 0.8.9 accuracy fill-in kmmlu:50 gsm8k:50 |
| 2026-12-23 | 0.8.9 | `gemma-4-26B-A4B-it-oQ8e-mtp` | gsm8k | 96.0% | 98.0% | 48/50 | 1 | 43.3 | 8 | off | deterministic | oMLX 0.8.9 accuracy fill-in kmmlu:50 gsm8k:50 |
| 2026-12-23 | 0.8.9 | `gemma-4-26B-A4B-it-oQ8e-mtp` | kmmlu | 72.0% | 72.0% | 36/50 | 0 | 10.0 | 8 | off | deterministic | oMLX 0.8.9 accuracy fill-in kmmlu:50 gsm8k:50 |
| 2026-12-23 | 0.8.9 | `muse-glimmer-1.5-splash` | gsm8k | 98.0% | 98.0% | 49/50 | 0 | 97.3 | 8 | on | deterministic | oMLX 0.8.9 accuracy fill-in kmmlu:50 gsm8k:50 |
| 2026-12-23 | 0.8.9 | `muse-glimmer-1.5-splash` | kmmlu | 86.0% | 87.8% | 43/50 | 1 | 192.2 | 8 | on | deterministic | oMLX 0.8.9 accuracy fill-in kmmlu:50 gsm8k:50 |
| 2026-12-23 | 0.8.9 | `Qwen3.8-Flash-Next-UD-IQ4_XS` | gsm8k | 92.0% | 97.9% | 46/50 | 3 | 19.5 | 8 | off | deterministic | oMLX 0.8.9 accuracy fill-in kmmlu:50 gsm8k:50 |
| 2026-12-23 | 0.8.9 | `Qwen3.8-Flash-Next-UD-IQ4_XS` | kmmlu | 62.0% | 62.0% | 31/50 | 0 | 4.5 | 8 | off | deterministic | oMLX 0.8.9 accuracy fill-in kmmlu:50 gsm8k:50 |
| 2026-12-23 | 0.8.9 | `Inkling-2-Mini-UD-Q8_K_XL` | gsm8k | 96.0% | 96.0% | 48/50 | 0 | 61.6 | 8 | on | deterministic | oMLX 0.8.9 accuracy fill-in kmmlu:50 gsm8k:50 |
| 2026-12-23 | 0.8.9 | `Inkling-2-Mini-UD-Q8_K_XL` | kmmlu | 68.0% | 91.9% | 34/50 | 13 | 192.1 | 8 | on | deterministic | oMLX 0.8.9 accuracy fill-in kmmlu:50 gsm8k:50 |
| 2026-12-23 | 0.8.9 | `Qwen4-35B-A3B-oQ8e-mtp` | gsm8k | 94.0% | 94.0% | 47/50 | 0 | 42.8 | 8 | off | deterministic | oMLX 0.8.9 accuracy fill-in kmmlu:50 gsm8k:50 |
| 2026-12-23 | 0.8.9 | `Qwen4-35B-A3B-oQ8e-mtp` | kmmlu | 64.0% | 65.2% | 32/50 | 4 | 16.3 | 8 | off | deterministic | oMLX 0.8.9 accuracy fill-in kmmlu:50 gsm8k:50 |
| 2026-12-23 | 0.8.9 | `Qwen3.8-Flash-Next-oQ4e-mtp` | gsm8k | 92.0% | 95.8% | 46/50 | 2 | 52.0 | 8 | off | deterministic | oMLX 0.8.9 accuracy fill-in kmmlu:50 gsm8k:50 |
| 2026-12-23 | 0.8.9 | `Qwen3.8-Flash-Next-oQ4e-mtp` | kmmlu | 62.0% | 62.5% | 31/50 | 2 | 13.7 | 8 | off | deterministic | oMLX 0.8.9 accuracy fill-in kmmlu:50 gsm8k:50 |
| 2026-12-23 | 0.8.9 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | gsm8k | 98.0% | 98.0% | 49/50 | 0 | 70.4 | 8 | on | deterministic | oMLX 0.8.9 accuracy fill-in kmmlu:50 gsm8k:50 |
| 2026-12-23 | 0.8.9 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | kmmlu | 86.0% | 87.5% | 43/50 | 2 | 218.8 | 8 | on | deterministic | oMLX 0.8.9 accuracy fill-in kmmlu:50 gsm8k:50 |
| 2026-12-23 | 0.8.9 | `Qwen3.6-35B-A3B-oQ8e-mtp` | arc_challenge | 93.8% | 93.8% | 375/400 | 0 | 37.4 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen3.6-35B-A3B-oQ8e-mtp` | gsm8k | 93.3% | 97.2% | 280/300 | 13 | 199.9 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen3.6-35B-A3B-oQ8e-mtp` | hellaswag | 93.0% | 93.0% | 372/400 | 0 | 40.9 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen3.6-35B-A3B-oQ8e-mtp` | kmmlu | 62.6% | 62.7% | 313/500 | 1 | 48.7 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen3.6-35B-A3B-oQ8e-mtp` | truthfulqa | 89.0% | 89.0% | 267/300 | 0 | 28.4 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen3.6-35B-A3B-oQ8e-mtp` | winogrande | 81.0% | 81.0% | 324/400 | 0 | 43.4 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `gemma-4-26B-A4B-it-oQ8e-mtp` | arc_challenge | 95.5% | 95.5% | 382/400 | 0 | 42.2 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `gemma-4-26B-A4B-it-oQ8e-mtp` | gsm8k | 95.3% | 97.3% | 286/300 | 6 | 241.8 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `gemma-4-26B-A4B-it-oQ8e-mtp` | hellaswag | 87.0% | 87.0% | 348/400 | 0 | 49.4 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `gemma-4-26B-A4B-it-oQ8e-mtp` | kmmlu | 67.2% | 67.3% | 336/500 | 1 | 58.9 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `gemma-4-26B-A4B-it-oQ8e-mtp` | truthfulqa | 87.7% | 87.9% | 263/300 | 3 | 34.4 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `gemma-4-26B-A4B-it-oQ8e-mtp` | winogrande | 77.8% | 77.8% | 311/400 | 0 | 43.5 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen3.8-27B-oQ8e-mtp` | arc_challenge | 94.8% | 94.8% | 379/400 | 0 | 102.2 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen3.8-27B-oQ8e-mtp` | gsm8k | 93.0% | 98.6% | 279/300 | 18 | 577.1 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen3.8-27B-oQ8e-mtp` | hellaswag | 93.5% | 93.5% | 374/400 | 0 | 130.2 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen3.8-27B-oQ8e-mtp` | kmmlu | 64.2% | 64.8% | 321/500 | 5 | 151.0 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen3.8-27B-oQ8e-mtp` | truthfulqa | 86.7% | 86.7% | 260/300 | 0 | 80.7 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen3.8-27B-oQ8e-mtp` | winogrande | 81.0% | 81.0% | 324/400 | 0 | 97.1 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen3.8-Flash-Next-UD-IQ4_XS` | arc_challenge | 97.2% | 97.2% | 389/400 | 0 | 21.4 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen3.8-Flash-Next-UD-IQ4_XS` | gsm8k | 94.0% | 98.2% | 282/300 | 14 | 118.2 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen3.8-Flash-Next-UD-IQ4_XS` | hellaswag | 94.2% | 94.2% | 377/400 | 0 | 35.9 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen3.8-Flash-Next-UD-IQ4_XS` | kmmlu | 67.4% | 68.6% | 337/500 | 9 | 34.4 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen3.8-Flash-Next-UD-IQ4_XS` | truthfulqa | 94.3% | 94.3% | 283/300 | 0 | 19.4 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen3.8-Flash-Next-UD-IQ4_XS` | winogrande | 88.2% | 88.2% | 353/400 | 0 | 21.8 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen4-35B-A3B-oQ8e-mtp` | arc_challenge | 86.8% | 86.8% | 347/400 | 0 | 48.3 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen4-35B-A3B-oQ8e-mtp` | gsm8k | 95.3% | 96.0% | 286/300 | 2 | 172.1 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen4-35B-A3B-oQ8e-mtp` | hellaswag | 93.2% | 93.2% | 373/400 | 0 | 54.1 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen4-35B-A3B-oQ8e-mtp` | kmmlu | 61.6% | 62.9% | 308/500 | 31 | 95.4 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen4-35B-A3B-oQ8e-mtp` | truthfulqa | 79.0% | 79.0% | 237/300 | 0 | 36.0 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen4-35B-A3B-oQ8e-mtp` | winogrande | 76.5% | 76.5% | 306/400 | 0 | 43.5 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen3.8-Flash-Next-oQ4e-mtp` | arc_challenge | 97.2% | 97.2% | 389/400 | 0 | 79.8 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen3.8-Flash-Next-oQ4e-mtp` | gsm8k | 94.3% | 97.6% | 283/300 | 10 | 312.1 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen3.8-Flash-Next-oQ4e-mtp` | hellaswag | 94.5% | 94.5% | 378/400 | 0 | 109.5 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen3.8-Flash-Next-oQ4e-mtp` | kmmlu | 65.4% | 66.4% | 327/500 | 9 | 111.1 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen3.8-Flash-Next-oQ4e-mtp` | truthfulqa | 95.0% | 95.0% | 285/300 | 0 | 61.8 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-23 | 0.8.9 | `Qwen3.8-Flash-Next-oQ4e-mtp` | winogrande | 90.2% | 90.2% | 361/400 | 0 | 81.8 | 8 | off | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-24 | 0.8.9 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | arc_challenge | 96.0% | 96.0% | 384/400 | 0 | 170.6 | 8 | on | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-24 | 0.8.9 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | gsm8k | 98.3% | 98.3% | 295/300 | 1 | 474.4 | 8 | on | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-24 | 0.8.9 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | hellaswag | 86.5% | 86.5% | 346/400 | 0 | 388.5 | 8 | on | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-24 | 0.8.9 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | kmmlu | 81.4% | 84.0% | 407/500 | 25 | 2010.1 | 8 | on | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-24 | 0.8.9 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | truthfulqa | 87.3% | 87.8% | 262/300 | 4 | 597.3 | 8 | on | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-24 | 0.8.9 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | winogrande | 85.0% | 85.2% | 340/400 | 1 | 443.6 | 8 | on | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-24 | 0.8.9 | `muse-glimmer-1.5-splash` | arc_challenge | 96.2% | 96.2% | 385/400 | 0 | 304.3 | 8 | on | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-24 | 0.8.9 | `muse-glimmer-1.5-splash` | gsm8k | 98.3% | 98.3% | 295/300 | 0 | 549.3 | 8 | on | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-24 | 0.8.9 | `muse-glimmer-1.5-splash` | hellaswag | 92.5% | 92.7% | 370/400 | 1 | 875.0 | 8 | on | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-24 | 0.8.9 | `muse-glimmer-1.5-splash` | kmmlu | 83.0% | 85.6% | 415/500 | 15 | 2003.7 | 8 | on | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-24 | 0.8.9 | `muse-glimmer-1.5-splash` | truthfulqa | 94.7% | 96.0% | 284/300 | 4 | 811.5 | 8 | on | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-24 | 0.8.9 | `muse-glimmer-1.5-splash` | winogrande | 96.2% | 96.7% | 385/400 | 2 | 1142.5 | 8 | on | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-24 | 0.8.9 | `Inkling-2-Mini-UD-Q8_K_XL` | arc_challenge | 95.0% | 96.0% | 380/400 | 4 | 219.1 | 8 | on | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-24 | 0.8.9 | `Inkling-2-Mini-UD-Q8_K_XL` | gsm8k | 97.7% | 98.3% | 293/300 | 2 | 300.2 | 8 | on | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-24 | 0.8.9 | `Inkling-2-Mini-UD-Q8_K_XL` | hellaswag | 85.2% | 87.2% | 341/400 | 9 | 544.3 | 8 | on | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-24 | 0.8.9 | `Inkling-2-Mini-UD-Q8_K_XL` | kmmlu | 64.4% | 85.0% | 322/500 | 121 | 1976.8 | 8 | on | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-24 | 0.8.9 | `Inkling-2-Mini-UD-Q8_K_XL` | truthfulqa | 77.7% | 85.4% | 233/300 | 27 | 555.2 | 8 | on | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
| 2026-12-24 | 0.8.9 | `Inkling-2-Mini-UD-Q8_K_XL` | winogrande | 86.0% | 90.0% | 344/400 | 18 | 415.1 | 8 | on | deterministic | oMLX 0.8.9 deep accuracy (N=500 KMMLU / 300 GSM8K / 400 others), deterministic, batch 8 |
