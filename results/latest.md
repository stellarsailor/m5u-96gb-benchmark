> 🌐 **English** · [한국어](../docs/ko/results/latest.md) · [日本語](../docs/ja/results/latest.md)

# Latest Benchmark Results — oMLX 0.8.8

- **Host**: `mac-studio` (M5 Ultra, 96GB)
- **Stack**: oMLX `0.8.8` (build `4426`) · macOS `27.3.1` · mlx `0.32.5` · mlx-lm `0.32.3.dev8+g0d4d3d04f` · mlx-vlm `0.8.1`
- **Baseline**: `gen_len=128`, isolated via `gateway /v1/bench` FIFO + resident-model cleanup

## Leaderboard (Single Request — `PP / TG` tok/s)

| model | quant | size GB | ctx | flags | code 1k | code 4k | code 32k | code 64k | code 128k | novel_ko 4k | peak GB |
|---|---|---:|---:|---|---|---|---|---|---|---|---:|
| `Qwen3.6-35B-A3B-oQ8e-mtp` | oQ8e-mtp | 37.8 | 256k | MTP | 6684.5 / **254.2** | 9326.1 / **226.9** | 6819.2 / **324.9** | 5344.8 / **195.0** | 3690.6 / **161.3** | 9349.8 / **203.3** | 40.8 |
| `Qwen4-35B-A3B-oQ8e-mtp` | oQ8e-mtp | 60.7 | 1M | MTP, PLE-SSD, A8 | 2453.3 / **190.5** | 4425.0 / **169.9** | 8222.1 / **227.9** | 8343.2 / **184.4** | 9381.7 / **153.6** | 3433.0 / **147.1** | 42.1 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | oQ8e-mtp | 28.2 | 256k | MTP | 6793.8 / **170.5** | 7832.8 / **159.8** | 6358.4 / **112.2** | 5155.4 / **93.0** | 3715.1 / **63.0** | 7845.5 / **96.2** | 32.2 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | oQ4e-mtp | 105.3 | 192k | MTP, PLE-SSD, A8 | 1749.2 / **134.7** | 2903.6 / **159.4** | 5017.8 / **135.2** | 4908.9 / **130.3** | 5163.7 / **101.6** | 2422.4 / **110.2** | 77.5 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | oQ4e-mtp | 57.1 | 1M | MTP | 3177.8 / **141.3** | 4368.5 / **143.6** | 4558.8 / **131.2** | 4559.9 / **166.3** | 4366.9 / **221.8** | 4577.4 / **175.8** | 59.5 |
| `Inkling-2-Mini-oQ4e-mtp` | oQ4e-mtp | 16.5 | 1M | MTP | 3592.6 / **81.0** | 4585.0 / **123.2** | 4265.2 / **115.8** | 3878.3 / **109.8** | 3317.9 / **95.3** | 4567.1 / **91.4** | 24.5 |
| `Qwen3.8-27B-oQ8e-mtp` | oQ8e-mtp | 29.3 | 256k | MTP, A8 | 1856.9 / **86.2** | 1979.2 / **72.6** | 1700.9 / **151.3** | 1424.8 / **69.4** | 1073.0 / **69.4** | 1962.7 / **55.9** | 40.2 |
| `Muse-Glimmer-1.5-30B-MLX-4bit` | 4bit | 17.0 | 1M | no-MTP, A8 | 1092.3 / **42.7** | 1112.7 / **42.7** | 1049.7 / **40.7** | 979.0 / **38.6** | 866.8 / **35.3** | 1106.3 / **42.6** | 19.6 |

## Accuracy Summary (oMLX 0.8.8 — see `accuracy.md`)

| model | quant | gsm8k | kmmlu |
|---|---|---|---|
| `Inkling-2-Mini-oQ4e-mtp` | oQ4e-mtp | **96.0%** (48/50) | **72.0%** (36/50) |
| `Muse-Glimmer-1.5-30B-MLX-4bit` | 4bit | **98.0%** (49/50) | **86.0%** (43/50) |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | oQ4e-mtp | **98.0%** (49/50) | **86.0%** (43/50) |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | oQ8e-mtp | **94.0%** (47/50) | **60.0%** (30/50) |
| `Qwen3.8-27B-oQ8e-mtp` | oQ8e-mtp | **92.0%** (46/50) | **60.0%** (30/50) |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | oQ4e-mtp | **92.0%** (46/50) | **46.0%** (23/50) |
| `Qwen4-35B-A3B-oQ8e-mtp` | oQ8e-mtp | **94.0%** (47/50) | **62.0%** (31/50) |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | oQ8e-mtp | **96.0%** (48/50) | **72.0%** (36/50) |

## Detailed Measurements (oMLX 0.8.8)

> `peak GB`: MLX active peak · `phys GB`: OS process physical footprint peak · `GPU%`: avg/max · `therm`: macOS thermal pressure max (`0` = nominal)

| date | model | profile | prompt | batch | PP tok/s | TG tok/s | TTFT ms | TPOT ms | peak GB | phys GB | GPU% | therm | flags |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 2026-12-22 | `Inkling-2-Mini-oQ4e-mtp` | code_python | 1024 | 1 | 3592.6 | 81.0 | 285.0 | 12.45 | 18.1 | 18.9 | 92/99% | 0 | MTP |
| 2026-12-22 | `Inkling-2-Mini-oQ4e-mtp` | code_python | 4096 | 1 | 4585.0 | 123.2 | 893.4 | 8.18 | 19.9 | 20.8 | 96/100% | 0 | MTP |
| 2026-12-22 | `Inkling-2-Mini-oQ4e-mtp` | code_python | 32768 | 1 | 4265.2 | 115.8 | 7682.6 | 8.70 | 20.9 | 21.9 | 95/100% | 0 | MTP |
| 2026-12-22 | `Inkling-2-Mini-oQ4e-mtp` | novel_ko | 4096 | 1 | 4567.1 | 91.4 | 896.9 | 11.02 | 20.1 | 21.4 | 94/100% | 0 | MTP |
| 2026-12-22 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 1024 | 1 | 3177.8 | 141.3 | 322.2 | 7.13 | 56.9 | 58.0 | 85/91% | 0 | MTP |
| 2026-12-22 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 4096 | 1 | 4368.5 | 143.6 | 937.6 | 7.02 | 58.2 | 59.2 | 93/100% | 0 | MTP |
| 2026-12-22 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 32768 | 1 | 4558.8 | 131.2 | 7187.8 | 7.68 | 58.4 | 59.9 | 66/100% | 0 | MTP |
| 2026-12-22 | `Qwen3.8-27B-oQ8e-mtp` | code_python | 1024 | 1 | 1856.9 | 86.2 | 551.5 | 11.70 | 30.2 | 31.4 | 87/100% | 0 | MTP, A8 |
| 2026-12-22 | `Qwen3.8-27B-oQ8e-mtp` | code_python | 4096 | 1 | 1979.2 | 72.6 | 2069.6 | 13.88 | 31.3 | 32.5 | 95/100% | 0 | MTP, A8 |
| 2026-12-22 | `Qwen3.8-27B-oQ8e-mtp` | code_python | 32768 | 1 | 1700.9 | 151.3 | 19264.9 | 6.66 | 33.2 | 34.8 | 98/100% | 0 | MTP, A8 |
| 2026-12-22 | `Qwen3.8-27B-oQ8e-mtp` | novel_ko | 4096 | 1 | 1962.7 | 55.9 | 2086.9 | 18.03 | 31.5 | 32.6 | 94/100% | 0 | MTP, A8 |
| 2026-12-22 | `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 1024 | 1 | 6684.5 | 254.2 | 153.2 | 3.97 | 37.4 | 38.2 | 48/67% | 0 | MTP |
| 2026-12-22 | `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 4096 | 1 | 9326.1 | 226.9 | 439.2 | 4.44 | 38.0 | 39.0 | 77/95% | 0 | MTP |
| 2026-12-22 | `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 32768 | 1 | 6819.2 | 324.9 | 4805.2 | 3.10 | 38.6 | 40.4 | 92/100% | 0 | MTP |
| 2026-12-22 | `Qwen3.6-35B-A3B-oQ8e-mtp` | novel_ko | 4096 | 1 | 9349.8 | 203.3 | 438.1 | 4.96 | 38.1 | 39.1 | 62/92% | 0 | MTP |
| 2026-12-22 | `gemma-4-26B-A4B-it-oQ8e-mtp` | novel_ko | 4096 | 1 | 7845.5 | 96.2 | 522.1 | 10.48 | 28.4 | 29.6 | 89/98% | 0 | MTP |
| 2026-12-22 | `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 1024 | 1 | 2453.3 | 190.5 | 417.4 | 5.29 | 37.6 | 38.4 | 67/82% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-22 | `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 4096 | 1 | 4425.0 | 169.9 | 925.6 | 5.93 | 37.7 | 39.4 | 81/96% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-22 | `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 32768 | 1 | 8222.1 | 227.9 | 3985.4 | 4.42 | 39.5 | 41.9 | 88/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-22 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 1024 | 1 | 1749.2 | 134.7 | 585.4 | 7.48 | 71.9 | 73.5 | 80/95% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-22 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 4096 | 1 | 2903.6 | 159.4 | 1410.7 | 6.32 | 72.1 | 74.1 | 81/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-22 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 32768 | 1 | 5017.8 | 135.2 | 6530.4 | 7.45 | 74.5 | 77.7 | 86/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-22 | `Qwen3.8-Flash-Next-oQ4e-mtp` | novel_ko | 4096 | 1 | 2422.4 | 110.2 | 1690.9 | 9.15 | 72.2 | 74.2 | 62/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-22 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | novel_ko | 4096 | 1 | 4577.4 | 175.8 | 894.8 | 5.73 | 58.3 | 60.1 | 90/100% | 0 | MTP |
| 2026-12-22 | `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 1024 | 1 | 6793.8 | 170.5 | 150.7 | 5.91 | 27.7 | 29.4 | 85/87% | 0 | MTP |
| 2026-12-22 | `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 4096 | 1 | 7832.8 | 159.8 | 522.9 | 6.31 | 28.7 | 30.8 | 90/98% | 0 | MTP |
| 2026-12-22 | `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 32768 | 1 | 6358.4 | 112.2 | 5153.5 | 8.99 | 29.3 | 31.3 | 96/100% | 0 | MTP |
| 2026-12-22 | `Qwen4-35B-A3B-oQ8e-mtp` | novel_ko | 4096 | 1 | 3433.0 | 147.1 | 1193.1 | 6.85 | 37.8 | 40.1 | 61/96% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-22 | `Muse-Glimmer-1.5-30B-MLX-4bit` | code_python | 1024 | 1 | 1092.3 | 42.7 | 937.4 | 23.60 | 16.0 | 18.0 | 96/100% | 0 | no-MTP, A8 |
| 2026-12-22 | `Muse-Glimmer-1.5-30B-MLX-4bit` | code_python | 4096 | 1 | 1112.7 | 42.7 | 3681.1 | 23.61 | 16.4 | 18.6 | 78/100% | 0 | no-MTP, A8 |
| 2026-12-22 | `Muse-Glimmer-1.5-30B-MLX-4bit` | code_python | 32768 | 1 | 1049.7 | 40.7 | 31216.7 | 24.74 | 17.1 | 19.4 | 99/100% | 0 | no-MTP, A8 |
| 2026-12-22 | `Muse-Glimmer-1.5-30B-MLX-4bit` | novel_ko | 4096 | 1 | 1106.3 | 42.6 | 3702.5 | 23.64 | 16.4 | 18.7 | 99/100% | 0 | no-MTP, A8 |
| 2026-12-22 | `Inkling-2-Mini-oQ4e-mtp` | code_python | 65536 | 1 | 3878.3 | 109.8 | 16898.0 | 9.18 | 22.1 | 25.0 | 97/100% | 0 | MTP |
| 2026-12-22 | `Inkling-2-Mini-oQ4e-mtp` | code_python | 131072 | 1 | 3317.9 | 95.3 | 39504.9 | 10.57 | 24.5 | 27.6 | 97/100% | 0 | MTP |
| 2026-12-22 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 65536 | 1 | 4559.9 | 166.3 | 14372.3 | 6.06 | 58.8 | 61.7 | 97/100% | 0 | MTP |
| 2026-12-22 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 131072 | 1 | 4366.9 | 221.8 | 30015.2 | 4.54 | 59.5 | 62.9 | 95/100% | 0 | MTP |
| 2026-12-22 | `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 65536 | 1 | 5344.8 | 195.0 | 12261.6 | 5.17 | 39.4 | 42.0 | 97/100% | 0 | MTP |
| 2026-12-22 | `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 131072 | 1 | 3690.6 | 161.3 | 35514.9 | 6.25 | 40.8 | 43.6 | 98/100% | 0 | MTP |
| 2026-12-22 | `Qwen3.8-27B-oQ8e-mtp` | code_python | 65536 | 1 | 1424.8 | 69.4 | 45995.3 | 14.52 | 35.6 | 38.3 | 99/100% | 0 | MTP, A8 |
| 2026-12-22 | `Qwen3.8-27B-oQ8e-mtp` | code_python | 131072 | 1 | 1073.0 | 69.4 | 122156.2 | 14.52 | 40.2 | 42.4 | 99/100% | 0 | MTP, A8 |
| 2026-12-22 | `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 65536 | 1 | 8343.2 | 184.4 | 7855.0 | 5.47 | 40.4 | 43.7 | 88/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-22 | `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 131072 | 1 | 9381.7 | 153.6 | 13971.1 | 6.56 | 42.1 | 45.9 | 96/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-22 | `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 65536 | 1 | 5155.4 | 93.0 | 12712.2 | 10.83 | 29.5 | 32.5 | 77/100% | 0 | MTP |
| 2026-12-22 | `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 131072 | 1 | 3715.1 | 63.0 | 35280.6 | 15.99 | 32.2 | 34.9 | 76/100% | 0 | MTP |
| 2026-12-22 | `Muse-Glimmer-1.5-30B-MLX-4bit` | code_python | 65536 | 1 | 979.0 | 38.6 | 66940.8 | 26.09 | 18.0 | 20.4 | 98/100% | 0 | no-MTP, A8 |
| 2026-12-22 | `Muse-Glimmer-1.5-30B-MLX-4bit` | code_python | 131072 | 1 | 866.8 | 35.3 | 151205.2 | 28.52 | 19.6 | 22.0 | 94/100% | 1 | no-MTP, A8 |
| 2026-12-22 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 65536 | 1 | 4908.9 | 130.3 | 13350.3 | 7.74 | 75.6 | 78.6 | 91/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-22 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 131072 | 1 | 5163.7 | 101.6 | 25383.1 | 9.92 | 77.5 | 80.8 | 95/100% | 0 | MTP, PLE-SSD, A8 |

> Note: 42 invalid/superseded row(s) marked `valid: false` in `results.jsonl` are preserved for auditability and excluded from the tables above.
