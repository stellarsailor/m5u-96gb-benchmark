> 🌐 [English](../../../results/accuracy.md) · **한국어** · [日本語](../../ja/results/accuracy.md)

# 정확도 벤치마크 결과

## 요약 — oMLX 0.8.5

| model | quant | size GB | flags | gsm8k | kmmlu |
|---|---|---:|---|---|---|
| `Qwen4-35B-A3B-oQ4e-mtp` | oQ4e-mtp | 34.4 | MTP, PLE-SSD, A8 | **94.0%** (47/50) | **56.0%** (28/50) |
| `Qwen4-35B-A3B-oQ6e-mtp` | oQ6e-mtp | 47.6 | MTP, PLE-SSD, A8 | **96.0%** (48/50) | **64.0%** (32/50) |
| `Qwen4-35B-A3B-oQ8e-mtp` | oQ8e-mtp | 60.7 | MTP, PLE-SSD, A8 | **92.0%** (46/50) | **64.0%** (32/50) |

> 참고: 샘플링 실행(예: `n=50`)은 양자화 간 큰 경향 비교용이며, 1~2문항 차이는 표본 오차 범위로 해석하세요.

## 전체 정확도 실행 기록

| date | version | model | benchmark | accuracy | finished acc | correct/total | truncated | time s | batch | thinking | sampling | notes |
|---|---|---|---|---:|---:|---:|---:|---:|---:|---|---|---|
| 2026-12-18 | 0.8.5 | `Qwen4-35B-A3B-oQ8e-mtp` | gsm8k | 92.0% | 92.0% | 46/50 | 0 | 42.3 | 8 | off | deterministic | Qwen4 quant comparison (oQ4e/oQ6e/oQ8e) |
| 2026-12-18 | 0.8.5 | `Qwen4-35B-A3B-oQ8e-mtp` | kmmlu | 64.0% | 65.2% | 32/50 | 4 | 19.6 | 8 | off | deterministic | Qwen4 quant comparison (oQ4e/oQ6e/oQ8e) |
| 2026-12-18 | 0.8.5 | `Qwen4-35B-A3B-oQ4e-mtp` | gsm8k | 94.0% | 94.0% | 47/50 | 0 | 48.3 | 8 | off | deterministic | Qwen4 quant comparison (oQ4e/oQ6e/oQ8e) |
| 2026-12-18 | 0.8.5 | `Qwen4-35B-A3B-oQ4e-mtp` | kmmlu | 56.0% | 57.1% | 28/50 | 1 | 18.6 | 8 | off | deterministic | Qwen4 quant comparison (oQ4e/oQ6e/oQ8e) |
| 2026-12-18 | 0.8.5 | `Qwen4-35B-A3B-oQ6e-mtp` | gsm8k | 96.0% | 96.0% | 48/50 | 0 | 41.8 | 8 | off | deterministic | Qwen4 quant comparison (oQ4e/oQ6e/oQ8e) |
| 2026-12-18 | 0.8.5 | `Qwen4-35B-A3B-oQ6e-mtp` | kmmlu | 64.0% | 63.8% | 32/50 | 3 | 21.6 | 8 | off | deterministic | Qwen4 quant comparison (oQ4e/oQ6e/oQ8e) |
