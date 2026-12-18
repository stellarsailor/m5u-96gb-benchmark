> 🌐 [English](../../../results/accuracy.md) · [한국어](../../ko/results/accuracy.md) · **日本語**

# 精度ベンチマーク結果

## サマリー — oMLX 0.8.5

| model | quant | size GB | flags | gsm8k | kmmlu |
|---|---|---:|---|---|---|
| `Qwen4-35B-A3B-oQ4e-mtp` | oQ4e-mtp | 34.4 | MTP, PLE-SSD, A8 | **94.0%** (47/50) | **56.0%** (28/50) |
| `Qwen4-35B-A3B-oQ6e-mtp` | oQ6e-mtp | 47.6 | MTP, PLE-SSD, A8 | **96.0%** (48/50) | **64.0%** (32/50) |
| `Qwen4-35B-A3B-oQ8e-mtp` | oQ8e-mtp | 60.7 | MTP, PLE-SSD, A8 | **92.0%** (46/50) | **64.0%** (32/50) |

> 注: サンプリング実行（例: `n=50`）は量子化間の傾向把握を目的としており、1〜2問の差は標本誤差の範囲として扱ってください。

## 全精度テスト履歴

| date | version | model | benchmark | accuracy | finished acc | correct/total | truncated | time s | batch | thinking | sampling | notes |
|---|---|---|---|---:|---:|---:|---:|---:|---:|---|---|---|
| 2026-12-18 | 0.8.5 | `Qwen4-35B-A3B-oQ8e-mtp` | gsm8k | 92.0% | 92.0% | 46/50 | 0 | 42.3 | 8 | off | deterministic | Qwen4 quant comparison (oQ4e/oQ6e/oQ8e) |
| 2026-12-18 | 0.8.5 | `Qwen4-35B-A3B-oQ8e-mtp` | kmmlu | 64.0% | 65.2% | 32/50 | 4 | 19.6 | 8 | off | deterministic | Qwen4 quant comparison (oQ4e/oQ6e/oQ8e) |
| 2026-12-18 | 0.8.5 | `Qwen4-35B-A3B-oQ4e-mtp` | gsm8k | 94.0% | 94.0% | 47/50 | 0 | 48.3 | 8 | off | deterministic | Qwen4 quant comparison (oQ4e/oQ6e/oQ8e) |
| 2026-12-18 | 0.8.5 | `Qwen4-35B-A3B-oQ4e-mtp` | kmmlu | 56.0% | 57.1% | 28/50 | 1 | 18.6 | 8 | off | deterministic | Qwen4 quant comparison (oQ4e/oQ6e/oQ8e) |
| 2026-12-18 | 0.8.5 | `Qwen4-35B-A3B-oQ6e-mtp` | gsm8k | 96.0% | 96.0% | 48/50 | 0 | 41.8 | 8 | off | deterministic | Qwen4 quant comparison (oQ4e/oQ6e/oQ8e) |
| 2026-12-18 | 0.8.5 | `Qwen4-35B-A3B-oQ6e-mtp` | kmmlu | 64.0% | 63.8% | 32/50 | 3 | 21.6 | 8 | off | deterministic | Qwen4 quant comparison (oQ4e/oQ6e/oQ8e) |
