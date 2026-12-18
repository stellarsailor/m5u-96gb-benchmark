> 🌐 **English** · [한국어](../docs/ko/results/latest.md) · [日本語](../docs/ja/results/latest.md)

# Latest Benchmark Results — oMLX 0.8.5

- **Host**: `mac-studio` (M5 Ultra, 96GB)
- **Stack**: oMLX `0.8.5` (build `4100`) · macOS `27.0.1` · mlx `0.32.5` · mlx-lm `0.32.3.dev8+g0d4d3d04f` · mlx-vlm `0.8.1`
- **Baseline**: `gen_len=128`, isolated via `gateway /v1/bench` FIFO + resident-model cleanup

## Leaderboard (Single Request — `PP / TG` tok/s)

| model | quant | size GB | ctx | flags | code 1k | code 4k | code 32k | code 64k | code 128k | novel_ko 4k | peak GB |
|---|---|---:|---:|---|---|---|---|---|---|---|---:|
| `Qwen3.6-35B-A3B-oQ8e-mtp` | oQ8e-mtp | 37.8 | 256k | MTP | 6121.3 / **251.0** | 8855.1 / **214.6** | 6637.1 / **236.0** | - | - | 8810.1 / **335.2** | 38.4 |
| `Qwen4-35B-A3B-oQ6e-mtp` | oQ6e-mtp | 47.6 | 1M | MTP, PLE-SSD, A8 | 1187.4 / **188.4** | 2159.1 / **172.0** | 5383.3 / **259.7** | 5433.7 / **178.6** | 8319.4 / **147.3** | 1569.9 / **133.5** | 35.2 |
| `Qwen4-35B-A3B-oQ4e-mtp` | oQ4e-mtp | 34.4 | 1M | MTP, PLE-SSD, A8 | 1240.6 / **194.9** | 2216.7 / **171.2** | 5708.8 / **254.6** | - | - | 1614.2 / **143.7** | 24.3 |
| `Qwen4-35B-A3B-oQ8e-mtp` | oQ8e-mtp | 60.7 | 1M | MTP, PLE-SSD, A8 | 1247.7 / **186.1** | 2233.1 / **151.9** | 5421.9 / **218.4** | 5534.3 / **165.6** | 8574.9 / **142.0** | 1558.8 / **118.6** | 42.8 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | oQ8e-mtp | 28.2 | 256k | MTP | 5723.6 / **189.8** | 6215.7 / **137.0** | 5106.0 / **114.9** | - | - | 6181.8 / **135.4** | 29.6 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | oQ4e-mtp | 105.3 | 192k | MTP, PLE-SSD, A8 | 1041.3 / **131.9** | 1810.6 / **128.3** | 3639.7 / **130.7** | 3338.2 / **115.7** | 2307.2 / **96.9** | 1235.7 / **96.8** | 78.1 |
| `Inkling-2-Mini-oQ4e-mtp` | oQ4e-mtp | 16.5 | 1M | MTP | 3088.2 / **86.6** | 4269.5 / **127.4** | 4065.9 / **138.0** | - | - | 4162.7 / **75.0** | 20.7 |
| `Qwen3.8-27B-oQ8e-mtp` | oQ8e-mtp | 29.3 | 256k | MTP, A8 | 1792.8 / **79.8** | 1947.2 / **68.1** | 1683.1 / **130.6** | 1412.3 / **66.4** | 1065.1 / **65.9** | 1926.7 / **51.4** | 39.8 |

## Accuracy Summary (oMLX 0.8.5 — see `accuracy.md`)

| model | quant | gsm8k | kmmlu |
|---|---|---|---|
| `Qwen4-35B-A3B-oQ4e-mtp` | oQ4e-mtp | **94.0%** (47/50) | **56.0%** (28/50) |
| `Qwen4-35B-A3B-oQ6e-mtp` | oQ6e-mtp | **96.0%** (48/50) | **64.0%** (32/50) |
| `Qwen4-35B-A3B-oQ8e-mtp` | oQ8e-mtp | **92.0%** (46/50) | **64.0%** (32/50) |

## Detailed Measurements (oMLX 0.8.5)

> `peak GB`: MLX active peak · `phys GB`: OS process physical footprint peak · `GPU%`: avg/max · `therm`: macOS thermal pressure max (`0` = nominal)

| date | model | profile | prompt | batch | PP tok/s | TG tok/s | TTFT ms | TPOT ms | peak GB | phys GB | GPU% | therm | flags |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 2026-12-18 | `Inkling-2-Mini-oQ4e-mtp` | code_python | 1024 | 1 | 3088.2 | 86.6 | 331.6 | 11.63 | 18.2 | 24.1 | 94/100% | 0 | MTP |
| 2026-12-18 | `Inkling-2-Mini-oQ4e-mtp` | code_python | 4096 | 1 | 4269.5 | 127.4 | 959.4 | 7.91 | 19.7 | 26.1 | 67/100% | 0 | MTP |
| 2026-12-18 | `Inkling-2-Mini-oQ4e-mtp` | code_python | 32768 | 1 | 4065.9 | 138.0 | 8059.2 | 7.30 | 20.7 | 27.6 | 94/100% | 0 | MTP |
| 2026-12-18 | `Inkling-2-Mini-oQ4e-mtp` | novel_ko | 4096 | 1 | 4162.7 | 75.0 | 984.0 | 13.45 | 19.9 | 26.1 | 74/100% | 0 | MTP |
| 2026-12-18 | `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 1024 | 1 | 6121.3 | 251.0 | 167.3 | 4.02 | 37.3 | 42.5 | 78/80% | 0 | MTP |
| 2026-12-18 | `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 4096 | 1 | 8855.1 | 214.6 | 462.6 | 4.70 | 37.8 | 43.9 | 88/97% | 0 | MTP |
| 2026-12-18 | `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 32768 | 1 | 6637.1 | 236.0 | 4937.1 | 4.27 | 38.4 | 44.8 | 95/100% | 0 | MTP |
| 2026-12-18 | `Qwen3.6-35B-A3B-oQ8e-mtp` | novel_ko | 4096 | 1 | 8810.1 | 335.2 | 464.9 | 3.01 | 37.9 | 43.0 | 81/89% | 0 | MTP |
| 2026-12-18 | `Qwen3.8-27B-oQ8e-mtp` | code_python | 1024 | 1 | 1792.8 | 79.8 | 571.2 | 12.62 | 29.8 | 35.8 | 94/100% | 0 | MTP, A8 |
| 2026-12-18 | `Qwen3.8-27B-oQ8e-mtp` | code_python | 4096 | 1 | 1947.2 | 68.1 | 2103.5 | 14.80 | 30.9 | 37.5 | 97/100% | 0 | MTP, A8 |
| 2026-12-18 | `Qwen3.8-27B-oQ8e-mtp` | code_python | 32768 | 1 | 1683.1 | 130.6 | 19469.2 | 7.72 | 32.8 | 39.7 | 99/100% | 0 | MTP, A8 |
| 2026-12-18 | `Qwen3.8-27B-oQ8e-mtp` | novel_ko | 4096 | 1 | 1926.7 | 51.4 | 2125.9 | 19.60 | 31.0 | 37.7 | 95/100% | 0 | MTP, A8 |
| 2026-12-18 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 1024 | 1 | 1041.3 | 131.9 | 983.4 | 7.64 | 71.7 | 77.7 | 69/93% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 4096 | 1 | 1810.6 | 128.3 | 2262.2 | 7.86 | 72.1 | 78.7 | 57/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 32768 | 1 | 3639.7 | 130.7 | 9002.9 | 7.71 | 74.8 | 82.6 | 72/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen3.8-Flash-Next-oQ4e-mtp` | novel_ko | 4096 | 1 | 1235.7 | 96.8 | 3314.7 | 10.41 | 72.2 | 78.8 | 48/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ4e-mtp` | code_python | 1024 | 1 | 1240.6 | 194.9 | 825.4 | 5.17 | 22.0 | 28.1 | 60/92% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ4e-mtp` | code_python | 4096 | 1 | 2216.7 | 171.2 | 1847.8 | 5.89 | 22.3 | 28.6 | 50/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ4e-mtp` | code_python | 32768 | 1 | 5708.8 | 254.6 | 5739.9 | 3.96 | 24.3 | 31.1 | 66/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ4e-mtp` | novel_ko | 4096 | 1 | 1614.2 | 143.7 | 2537.5 | 7.01 | 22.3 | 28.6 | 44/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ6e-mtp` | code_python | 1024 | 1 | 1187.4 | 188.4 | 862.4 | 5.35 | 29.8 | 35.9 | 56/90% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ6e-mtp` | code_python | 4096 | 1 | 2159.1 | 172.0 | 1897.1 | 5.86 | 30.1 | 36.5 | 51/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ6e-mtp` | code_python | 32768 | 1 | 5383.3 | 259.7 | 6087.0 | 3.88 | 32.4 | 38.9 | 75/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ6e-mtp` | novel_ko | 4096 | 1 | 1569.9 | 133.5 | 2609.1 | 7.55 | 30.2 | 36.0 | 32/96% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 1024 | 1 | 1247.7 | 186.1 | 820.7 | 5.42 | 37.4 | 43.6 | 58/93% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 4096 | 1 | 2233.1 | 151.9 | 1834.2 | 6.63 | 37.7 | 43.7 | 45/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 32768 | 1 | 5421.9 | 218.4 | 6043.7 | 4.61 | 39.8 | 46.7 | 69/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ8e-mtp` | novel_ko | 4096 | 1 | 1558.8 | 118.6 | 2627.7 | 8.50 | 37.8 | 43.4 | 31/96% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 1024 | 1 | 5723.6 | 189.8 | 178.9 | 5.31 | 27.7 | 34.0 | 74/81% | 0 | MTP |
| 2026-12-18 | `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 4096 | 1 | 6215.7 | 137.0 | 659.0 | 7.36 | 28.4 | 34.8 | 79/89% | 0 | MTP |
| 2026-12-18 | `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 32768 | 1 | 5106.0 | 114.9 | 6417.5 | 8.77 | 29.6 | 36.3 | 90/97% | 0 | MTP |
| 2026-12-18 | `gemma-4-26B-A4B-it-oQ8e-mtp` | novel_ko | 4096 | 1 | 6181.8 | 135.4 | 662.6 | 7.44 | 28.0 | 34.3 | 61/88% | 0 | MTP |
| 2026-12-18 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 65536 | 1 | 3338.2 | 115.7 | 19632.2 | 8.71 | 75.9 | 84.2 | 60/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 131072 | 1 | 2307.2 | 96.9 | 56808.8 | 10.41 | 78.1 | 86.8 | 46/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ6e-mtp` | code_python | 65536 | 1 | 5433.7 | 178.6 | 12061.0 | 5.64 | 33.3 | 40.3 | 69/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ6e-mtp` | code_python | 131072 | 1 | 8319.4 | 147.3 | 15754.9 | 6.84 | 35.2 | 42.7 | 86/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 65536 | 1 | 5534.3 | 165.6 | 11841.7 | 6.08 | 40.7 | 48.1 | 71/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 131072 | 1 | 8574.9 | 142.0 | 15285.5 | 7.10 | 42.8 | 50.5 | 97/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-18 | `Qwen3.8-27B-oQ8e-mtp` | code_python | 65536 | 1 | 1412.3 | 66.4 | 46403.1 | 15.18 | 35.2 | 42.0 | 97/100% | 0 | MTP, A8 |
| 2026-12-18 | `Qwen3.8-27B-oQ8e-mtp` | code_python | 131072 | 1 | 1065.1 | 65.9 | 123064.6 | 15.30 | 39.8 | 46.5 | 99/100% | 2 | MTP, A8 |

> Note: 2 legacy/verification row(s) marked `valid: false` in `results.jsonl` are preserved for auditability and excluded from the tables above.
