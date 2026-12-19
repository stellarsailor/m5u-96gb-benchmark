> 🌐 **English** · [한국어](../docs/ko/results/latest.md) · [日本語](../docs/ja/results/latest.md)

# Latest Benchmark Results — oMLX 0.8.6

- **Host**: `mac-studio` (M5 Ultra, 96GB)
- **Stack**: oMLX `0.8.6` (build `4345`) · macOS `27.0.1` · mlx `0.32.5` · mlx-lm `0.32.3.dev8+g0d4d3d04f` · mlx-vlm `0.8.1`
- **Baseline**: `gen_len=128`, isolated via `gateway /v1/bench` FIFO + resident-model cleanup

## Leaderboard (Single Request — `PP / TG` tok/s)

| model | quant | size GB | ctx | flags | code 1k | code 4k | code 32k | code 64k | code 128k | novel_ko 4k | peak GB |
|---|---|---:|---:|---|---|---|---|---|---|---|---:|
| `Qwen3.6-35B-A3B-oQ8e-mtp` | oQ8e-mtp | 37.8 | 256k | MTP | 1370.1 / **264.1** | 4050.8 / **214.5** | 6867.3 / **301.9** | - | - | 9234.0 / **237.4** | 38.6 |
| `Qwen4-35B-A3B-oQ4e-mtp` | oQ4e-mtp | 34.4 | 1M | MTP, PLE-SSD, A8 | 1343.3 / **204.5** | 3346.6 / **193.3** | 8221.4 / **189.8** | - | - | 4818.7 / **133.9** | 24.3 |
| `Qwen4-35B-A3B-oQ6e-mtp` | oQ6e-mtp | 47.6 | 1M | MTP, PLE-SSD, A8 | 722.3 / **171.7** | 2695.1 / **185.6** | 6775.7 / **226.3** | - | - | 4545.5 / **154.8** | 32.1 |
| `Qwen4-35B-A3B-oQ8e-mtp` | oQ8e-mtp | 60.7 | 1M | MTP, PLE-SSD, A8 | 1770.3 / **203.0** | 5168.1 / **163.5** | 7003.3 / **223.1** | - | - | 4396.0 / **124.0** | 39.7 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | oQ4e-mtp | 105.3 | 192k | MTP, PLE-SSD, A8 | 1985.0 / **155.2** | 3643.5 / **142.1** | 4981.6 / **143.9** | 5114.8 / **123.5** | 5199.5 / **102.4** | 2763.9 / **103.7** | 77.7 |
| `Inkling-2-Mini-oQ4e-mtp` | oQ4e-mtp | 16.5 | 1M | MTP | 1780.9 / **105.8** | 3406.8 / **131.2** | 4257.4 / **138.0** | - | - | 4525.0 / **81.5** | 20.7 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | oQ4e-mtp | 57.1 | 1M | MTP | 3634.1 / **116.5** | 4666.6 / **129.7** | 4970.9 / **134.7** | 4903.2 / **145.7** | 4723.5 / **164.4** | 4716.2 / **85.8** | 59.3 |
| `Qwen3.8-Flash-Next-oQ4h-mtp` | oQ4h-mtp | 105.2 | 192k | MTP, PLE-SSD | 1955.2 / **130.8** | 3131.9 / **116.1** | 4166.2 / **125.5** | 4171.1 / **113.9** | - | 2694.5 / **87.7** | 76.8 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | oQ8e-mtp | 28.2 | 256k | MTP | 6769.7 / **188.4** | 4915.5 / **94.1** | 6381.7 / **113.5** | - | - | 7847.3 / **106.2** | 29.1 |
| `Qwen3.8-27B-oQ8e-mtp` | oQ8e-mtp | 29.3 | 256k | MTP, A8 | 1858.2 / **90.8** | 1980.1 / **68.5** | 1698.0 / **129.8** | - | - | 1961.0 / **54.9** | 33.2 |

## Accuracy Summary (oMLX 0.8.6 — see `accuracy.md`)

| model | quant | arc_challenge | gsm8k | hellaswag | kmmlu | livecodebench | truthfulqa | winogrande |
|---|---|---|---|---|---|---|---|---|
| `Inkling-2-Mini-oQ4e-mtp` | oQ4e-mtp | - | - | - | - | **73.0%** (73/100) | - | - |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | oQ4e-mtp | **97.0%** (388/400) | **98.0%** (294/300) | **86.5%** (346/400) | **80.0%** (400/500) | **87.0%** (87/100) | **87.0%** (261/300) | **85.0%** (340/400) |
| `Qwen3.8-27B-oQ8e-mtp` | oQ8e-mtp | - | - | - | - | **85.0%** (85/100) | - | - |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | oQ4e-mtp | **97.5%** (390/400) | **94.0%** (282/300) | **94.2%** (377/400) | **65.4%** (327/500) | **86.0%** (86/100) | **94.3%** (283/300) | **90.2%** (361/400) |
| `Qwen3.8-Flash-Next-oQ4h-mtp` | oQ4h-mtp | **97.5%** (390/400) | **94.0%** (282/300) | **94.8%** (379/400) | **67.0%** (335/500) | **89.0%** (89/100) | **95.3%** (286/300) | **89.5%** (358/400) |
| `Qwen4-35B-A3B-oQ8e-mtp` | oQ8e-mtp | - | - | - | - | **63.0%** (63/100) | - | - |

## Detailed Measurements (oMLX 0.8.6)

> `peak GB`: MLX active peak · `phys GB`: OS process physical footprint peak · `GPU%`: avg/max · `therm`: macOS thermal pressure max (`0` = nominal)

| date | model | profile | prompt | batch | PP tok/s | TG tok/s | TTFT ms | TPOT ms | peak GB | phys GB | GPU% | therm | flags |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 2026-12-18 | `Inkling-2-Mini-oQ4e-mtp` | code_python | 1024 | 1 | 1780.9 | 105.8 | 575.0 | 9.53 | 18.2 | 19.1 | 92/100% | 0 | MTP |
| 2026-12-18 | `Inkling-2-Mini-oQ4e-mtp` | code_python | 4096 | 1 | 3406.8 | 131.2 | 1202.3 | 7.68 | 19.7 | 20.9 | 67/100% | 0 | MTP |
| 2026-12-18 | `Inkling-2-Mini-oQ4e-mtp` | code_python | 32768 | 1 | 4257.4 | 138.0 | 7696.7 | 7.30 | 20.7 | 22.1 | 97/100% | 0 | MTP |
| 2026-12-18 | `Inkling-2-Mini-oQ4e-mtp` | novel_ko | 4096 | 1 | 4525.0 | 81.5 | 905.2 | 12.37 | 19.9 | 21.1 | 92/100% | 0 | MTP |
| 2026-12-18 | `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 1024 | 1 | 1370.1 | 264.1 | 747.4 | 3.82 | 37.4 | 37.6 | 37/88% | 0 | MTP |
| 2026-12-18 | `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 4096 | 1 | 4050.8 | 214.5 | 1011.1 | 4.70 | 38.0 | 38.5 | 47/97% | 0 | MTP |
| 2026-12-18 | `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 32768 | 1 | 6867.3 | 301.9 | 4771.6 | 3.34 | 38.6 | 39.8 | 87/100% | 0 | MTP |
| 2026-12-18 | `Qwen3.6-35B-A3B-oQ8e-mtp` | novel_ko | 4096 | 1 | 9234.0 | 237.4 | 443.6 | 4.25 | 38.1 | 38.5 | 79/96% | 0 | MTP |
| 2026-12-18 | `Qwen3.8-27B-oQ8e-mtp` | code_python | 1024 | 1 | 1858.2 | 90.8 | 551.1 | 11.10 | 30.2 | 31.2 | 92/100% | 0 | MTP, A8 |
| 2026-12-18 | `Qwen3.8-27B-oQ8e-mtp` | code_python | 4096 | 1 | 1980.1 | 68.5 | 2068.6 | 14.70 | 31.3 | 32.6 | 94/100% | 0 | MTP, A8 |
| 2026-12-18 | `Qwen3.8-27B-oQ8e-mtp` | code_python | 32768 | 1 | 1698.0 | 129.8 | 19298.5 | 7.76 | 33.2 | 34.8 | 98/100% | 0 | MTP, A8 |
| 2026-12-18 | `Qwen3.8-27B-oQ8e-mtp` | novel_ko | 4096 | 1 | 1961.0 | 54.9 | 2088.7 | 18.36 | 31.5 | 32.6 | 94/100% | 0 | MTP, A8 |
| 2026-12-18 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 1024 | 1 | 2006.5 | 148.5 | 510.3 | 6.79 | 71.9 | 72.2 | 78/95% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 4096 | 1 | 2097.0 | 125.6 | 1953.3 | 8.03 | 72.3 | 73.7 | 63/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 32768 | 1 | 4270.5 | 100.0 | 7673.0 | 10.08 | 74.7 | 77.3 | 82/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen3.8-Flash-Next-oQ4e-mtp` | novel_ko | 4096 | 1 | 2766.5 | 111.4 | 1480.6 | 9.05 | 72.4 | 73.9 | 79/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ4e-mtp` | code_python | 1024 | 1 | 1343.3 | 204.5 | 762.3 | 4.93 | 22.2 | 22.3 | 57/93% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ4e-mtp` | code_python | 4096 | 1 | 3346.6 | 193.3 | 1223.9 | 5.21 | 22.4 | 23.4 | 51/97% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ4e-mtp` | code_python | 32768 | 1 | 8221.4 | 189.8 | 3985.7 | 5.31 | 24.3 | 25.8 | 86/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ4e-mtp` | novel_ko | 4096 | 1 | 4818.7 | 133.9 | 850.0 | 7.53 | 22.5 | 23.5 | 74/95% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ6e-mtp` | code_python | 1024 | 1 | 722.3 | 171.7 | 1417.7 | 5.87 | 30.0 | 30.6 | 36/88% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ6e-mtp` | code_python | 4096 | 1 | 2695.1 | 185.6 | 1519.8 | 5.43 | 30.2 | 31.2 | 42/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ6e-mtp` | code_python | 32768 | 1 | 6775.7 | 226.3 | 4836.1 | 4.45 | 32.1 | 33.7 | 72/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ6e-mtp` | novel_ko | 4096 | 1 | 4545.5 | 154.8 | 901.1 | 6.51 | 30.3 | 31.4 | 70/95% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 1024 | 1 | 1770.3 | 203.0 | 578.4 | 4.97 | 37.6 | 38.5 | 61/89% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 4096 | 1 | 5168.1 | 163.5 | 792.6 | 6.16 | 37.9 | 38.9 | 73/96% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 32768 | 1 | 7003.3 | 223.1 | 4678.9 | 4.52 | 39.7 | 41.4 | 74/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ8e-mtp` | novel_ko | 4096 | 1 | 4396.0 | 124.0 | 931.8 | 8.13 | 37.9 | 39.1 | 65/94% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 1024 | 1 | 6769.7 | 188.4 | 151.3 | 5.35 | 27.7 | 28.9 | 85/88% | 0 | MTP |
| 2026-12-18 | `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 4096 | 1 | 4915.5 | 94.1 | 833.3 | 10.71 | 28.5 | 30.0 | 79/98% | 0 | MTP |
| 2026-12-18 | `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 32768 | 1 | 6381.7 | 113.5 | 5134.7 | 8.88 | 29.1 | 30.5 | 95/100% | 0 | MTP |
| 2026-12-18 | `gemma-4-26B-A4B-it-oQ8e-mtp` | novel_ko | 4096 | 1 | 7847.3 | 106.2 | 522.0 | 9.49 | 28.4 | 29.0 | 87/97% | 0 | MTP |
| 2026-12-18 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 1024 | 1 | 3634.1 | 116.5 | 281.8 | 8.65 | 56.5 | 57.6 | 91/95% | 0 | MTP |
| 2026-12-18 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 4096 | 1 | 4666.6 | 129.7 | 877.7 | 7.77 | 57.8 | 60.8 | 94/100% | 0 | MTP |
| 2026-12-18 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 32768 | 1 | 4970.9 | 134.7 | 6591.9 | 7.48 | 58.1 | 61.1 | 82/100% | 0 | MTP |
| 2026-12-18 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | novel_ko | 4096 | 1 | 4716.2 | 85.8 | 868.5 | 11.75 | 57.9 | 61.3 | 92/100% | 0 | MTP |
| 2026-12-18 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 65536 | 1 | 4903.2 | 145.7 | 13365.9 | 6.92 | 58.6 | 62.1 | 94/100% | 0 | MTP |
| 2026-12-18 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 131072 | 1 | 4723.5 | 164.4 | 27748.9 | 6.13 | 59.3 | 63.0 | 92/100% | 0 | MTP |
| 2026-12-18 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 1024 | 1 | 1985.0 | 155.2 | 515.9 | 6.49 | 71.9 | 73.4 | 76/95% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 4096 | 1 | 3643.5 | 142.1 | 1124.2 | 7.09 | 72.3 | 74.8 | 64/99% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 32768 | 1 | 4981.6 | 143.9 | 6577.8 | 7.00 | 74.7 | 78.3 | 93/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen3.8-Flash-Next-oQ4e-mtp` | novel_ko | 4096 | 1 | 2763.9 | 103.7 | 1482.0 | 9.72 | 72.4 | 74.9 | 76/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 65536 | 1 | 5114.8 | 123.5 | 12812.9 | 8.16 | 75.7 | 79.6 | 84/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 131072 | 1 | 5199.5 | 102.4 | 25208.4 | 9.84 | 77.7 | 82.0 | 91/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen3.8-Flash-Next-oQ4h-mtp` | code_python | 1024 | 1 | 1955.2 | 130.8 | 523.7 | 7.70 | 72.9 | 74.8 | 85/100% | 0 | MTP, PLE-SSD |
| 2026-12-18 | `Qwen3.8-Flash-Next-oQ4h-mtp` | code_python | 4096 | 1 | 3131.9 | 116.1 | 1307.8 | 8.68 | 73.1 | 75.9 | 90/100% | 0 | MTP, PLE-SSD |
| 2026-12-18 | `Qwen3.8-Flash-Next-oQ4h-mtp` | code_python | 32768 | 1 | 4166.2 | 125.5 | 7865.3 | 8.03 | 75.7 | 79.6 | 98/100% | 0 | MTP, PLE-SSD |
| 2026-12-18 | `Qwen3.8-Flash-Next-oQ4h-mtp` | novel_ko | 4096 | 1 | 2694.5 | 87.7 | 1520.1 | 11.50 | 73.2 | 76.0 | 86/100% | 0 | MTP, PLE-SSD |
| 2026-12-18 | `Qwen3.8-Flash-Next-oQ4h-mtp` | code_python | 65536 | 1 | 4171.1 | 113.9 | 15711.8 | 8.85 | 76.8 | 80.9 | 97/100% | 0 | MTP, PLE-SSD |

> Note: 8 legacy/verification row(s) marked `valid: false` in `results.jsonl` are preserved for auditability and excluded from the tables above.
