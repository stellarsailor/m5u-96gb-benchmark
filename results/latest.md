> 🌐 **English** · [한국어](../docs/ko/results/latest.md) · [日本語](../docs/ja/results/latest.md)

# Latest Benchmark Results — oMLX 0.8.7

- **Host**: `mac-studio` (M5 Ultra, 96GB)
- **Stack**: oMLX `0.8.7` (build `4352`) · macOS `27.0.1` · mlx `0.32.5` · mlx-lm `0.32.3.dev8+g0d4d3d04f` · mlx-vlm `0.8.1`
- **Baseline**: `gen_len=128`, isolated via `gateway /v1/bench` FIFO + resident-model cleanup

## Leaderboard (Single Request — `PP / TG` tok/s)

| model | quant | size GB | ctx | flags | code 1k | code 4k | code 32k | novel_ko 4k | peak GB |
|---|---|---:|---:|---|---|---|---|---|---:|
| `Qwen3.6-35B-A3B-oQ8e-mtp` | oQ8e-mtp | 37.8 | 256k | MTP | 6659.5 / **256.1** | 9362.9 / **210.8** | 6846.9 / **330.7** | 9125.0 / **203.0** | 38.6 |
| `Qwen4-35B-A3B-oQ8e-mtp` | oQ8e-mtp | 60.7 | 1M | MTP, PLE-SSD, A8 | 2858.8 / **194.2** | 5203.6 / **172.4** | 8474.2 / **230.7** | 4688.8 / **125.1** | 39.7 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | oQ8e-mtp | 28.2 | 256k | MTP | 6826.8 / **170.9** | 7870.3 / **140.9** | 6416.2 / **114.1** | 7819.2 / **97.4** | 29.1 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | oQ4e-mtp | 57.1 | 1M | MTP | 3536.1 / **122.9** | 4571.1 / **133.2** | 4623.8 / **144.2** | 4640.1 / **111.4** | 57.9 |
| `Inkling-2-Mini-oQ4e-mtp` | oQ4e-mtp | 16.5 | 1M | MTP | 3612.4 / **95.0** | 4606.9 / **128.3** | 4233.6 / **123.8** | 4534.1 / **86.3** | 20.7 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | oQ4e-mtp | 105.3 | 192k | MTP, PLE-SSD, A8 | 1999.6 / **162.8** | 3373.0 / **126.7** | 5117.9 / **139.1** | 2830.2 / **105.7** | 74.7 |
| `Qwen3.8-Flash-Next-oQ4h-mtp` | oQ4h-mtp | 105.2 | 192k | MTP, PLE-SSD | 1819.6 / **128.1** | 3083.7 / **114.7** | 4147.1 / **122.7** | 2598.1 / **120.7** | 75.7 |
| `Qwen3.8-27B-oQ8e-mtp` | oQ8e-mtp | 29.3 | 256k | MTP, A8 | 1856.3 / **83.3** | 1985.3 / **78.9** | 1698.6 / **138.7** | 1957.7 / **57.0** | 33.2 |
| `Muse-Glimmer-1.5-30B-MLX-4bit` | 4bit | 19.1 | 1M | no-MTP | 1663.2 / **58.0** | 1654.3 / **57.5** | 1709.9 / **54.0** | 1818.0 / **57.3** | 15.8 |

## Detailed Measurements (oMLX 0.8.7)

> `peak GB`: MLX active peak · `phys GB`: OS process physical footprint peak · `GPU%`: avg/max · `therm`: macOS thermal pressure max (`0` = nominal)

| date | model | profile | prompt | batch | PP tok/s | TG tok/s | TTFT ms | TPOT ms | peak GB | phys GB | GPU% | therm | flags |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 2026-12-19 | `Inkling-2-Mini-oQ4e-mtp` | code_python | 1024 | 1 | 3612.4 | 95.0 | 283.5 | 10.61 | 18.2 | 18.9 | 95/100% | 0 | MTP |
| 2026-12-19 | `Inkling-2-Mini-oQ4e-mtp` | code_python | 4096 | 1 | 4606.9 | 128.3 | 889.1 | 7.86 | 19.7 | 20.5 | 98/100% | 0 | MTP |
| 2026-12-19 | `Inkling-2-Mini-oQ4e-mtp` | code_python | 32768 | 1 | 4233.6 | 123.8 | 7740.0 | 8.14 | 20.7 | 22.1 | 97/100% | 0 | MTP |
| 2026-12-19 | `Inkling-2-Mini-oQ4e-mtp` | novel_ko | 4096 | 1 | 4534.1 | 86.3 | 903.4 | 11.68 | 19.9 | 21.1 | 76/100% | 0 | MTP |
| 2026-12-19 | `Muse-Glimmer-1.5-30B-MLX-4bit` | code_python | 1024 | 1 | 1663.2 | 58.0 | 615.7 | 17.38 | 15.2 | 15.8 | 99/100% | 0 | no-MTP |
| 2026-12-19 | `Muse-Glimmer-1.5-30B-MLX-4bit` | code_python | 4096 | 1 | 1654.3 | 57.5 | 2475.9 | 17.54 | 15.5 | 16.1 | 59/100% | 0 | no-MTP |
| 2026-12-19 | `Muse-Glimmer-1.5-30B-MLX-4bit` | code_python | 32768 | 1 | 1709.9 | 54.0 | 19163.8 | 18.65 | 15.8 | 16.5 | 78/100% | 0 | no-MTP |
| 2026-12-19 | `Muse-Glimmer-1.5-30B-MLX-4bit` | novel_ko | 4096 | 1 | 1818.0 | 57.3 | 2253.0 | 17.59 | 15.5 | 16.1 | 100/100% | 0 | no-MTP |
| 2026-12-19 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 1024 | 1 | 3536.1 | 122.9 | 289.6 | 8.20 | 56.5 | 57.6 | 91/97% | 0 | MTP |
| 2026-12-19 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 4096 | 1 | 4571.1 | 133.2 | 896.1 | 7.57 | 57.8 | 58.5 | 95/99% | 0 | MTP |
| 2026-12-19 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 32768 | 1 | 4623.8 | 144.2 | 7086.8 | 6.99 | 57.9 | 59.5 | 96/100% | 0 | MTP |
| 2026-12-19 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | novel_ko | 4096 | 1 | 4640.1 | 111.4 | 882.7 | 9.05 | 57.9 | 58.7 | 92/100% | 0 | MTP |
| 2026-12-19 | `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 1024 | 1 | 6311.7 | 275.6 | 162.2 | 3.66 | 37.4 | 37.6 | 62/63% | 0 | MTP |
| 2026-12-19 | `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 4096 | 1 | 9179.0 | 231.3 | 446.2 | 4.36 | 38.0 | 39.2 | 72/97% | 0 | MTP |
| 2026-12-19 | `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 32768 | 1 | 6833.0 | 322.6 | 4795.6 | 3.12 | 38.6 | 39.8 | 90/100% | 0 | MTP |
| 2026-12-19 | `Qwen3.6-35B-A3B-oQ8e-mtp` | novel_ko | 4096 | 1 | 9125.0 | 203.0 | 448.9 | 4.96 | 38.1 | 38.5 | 76/91% | 0 | MTP |
| 2026-12-19 | `Qwen3.8-27B-oQ8e-mtp` | code_python | 1024 | 1 | 1856.3 | 83.3 | 551.6 | 12.09 | 30.2 | 31.2 | 90/100% | 0 | MTP, A8 |
| 2026-12-19 | `Qwen3.8-27B-oQ8e-mtp` | code_python | 4096 | 1 | 1985.3 | 78.9 | 2063.1 | 12.77 | 31.3 | 32.5 | 96/100% | 0 | MTP, A8 |
| 2026-12-19 | `Qwen3.8-27B-oQ8e-mtp` | code_python | 32768 | 1 | 1698.6 | 138.7 | 19291.5 | 7.27 | 33.2 | 34.6 | 99/100% | 0 | MTP, A8 |
| 2026-12-19 | `Qwen3.8-27B-oQ8e-mtp` | novel_ko | 4096 | 1 | 1957.7 | 57.0 | 2092.2 | 17.67 | 31.5 | 32.6 | 94/100% | 0 | MTP, A8 |
| 2026-12-19 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 1024 | 1 | 1999.6 | 162.8 | 512.1 | 6.19 | 71.9 | 72.3 | 79/95% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-19 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 4096 | 1 | 3373.0 | 126.7 | 1214.3 | 7.96 | 72.3 | 73.7 | 78/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-19 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 32768 | 1 | 5117.9 | 139.1 | 6402.6 | 7.25 | 74.7 | 77.4 | 94/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-19 | `Qwen3.8-Flash-Next-oQ4e-mtp` | novel_ko | 4096 | 1 | 2830.2 | 105.7 | 1447.3 | 9.53 | 72.4 | 73.8 | 72/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-19 | `Qwen3.8-Flash-Next-oQ4h-mtp` | code_python | 1024 | 1 | 1819.6 | 128.1 | 562.7 | 7.87 | 72.9 | 74.1 | 72/97% | 0 | MTP, PLE-SSD |
| 2026-12-19 | `Qwen3.8-Flash-Next-oQ4h-mtp` | code_python | 4096 | 1 | 3083.7 | 114.7 | 1328.3 | 8.79 | 73.1 | 74.8 | 82/100% | 0 | MTP, PLE-SSD |
| 2026-12-19 | `Qwen3.8-Flash-Next-oQ4h-mtp` | code_python | 32768 | 1 | 4147.1 | 122.7 | 7901.4 | 8.22 | 75.7 | 78.6 | 95/100% | 0 | MTP, PLE-SSD |
| 2026-12-19 | `Qwen3.8-Flash-Next-oQ4h-mtp` | novel_ko | 4096 | 1 | 2598.1 | 120.7 | 1576.5 | 8.35 | 73.2 | 74.9 | 82/100% | 0 | MTP, PLE-SSD |
| 2026-12-19 | `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 1024 | 1 | 2858.8 | 194.2 | 358.2 | 5.19 | 37.6 | 38.4 | 65/75% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-19 | `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 4096 | 1 | 5203.6 | 172.4 | 787.1 | 5.85 | 37.9 | 38.6 | 81/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-19 | `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 32768 | 1 | 8474.2 | 230.7 | 3866.8 | 4.37 | 39.7 | 41.2 | 92/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-19 | `Qwen4-35B-A3B-oQ8e-mtp` | novel_ko | 4096 | 1 | 4688.8 | 125.1 | 873.6 | 8.06 | 37.9 | 39.2 | 66/96% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-19 | `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 1024 | 1 | 6826.8 | 170.9 | 150.0 | 5.90 | 27.7 | 28.9 | 85/88% | 0 | MTP |
| 2026-12-19 | `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 4096 | 1 | 7870.3 | 140.9 | 520.4 | 7.15 | 28.5 | 30.0 | 90/97% | 0 | MTP |
| 2026-12-19 | `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 32768 | 1 | 6416.2 | 114.1 | 5107.0 | 8.84 | 29.1 | 30.5 | 77/100% | 0 | MTP |
| 2026-12-19 | `gemma-4-26B-A4B-it-oQ8e-mtp` | novel_ko | 4096 | 1 | 7819.2 | 97.4 | 523.8 | 10.34 | 28.4 | 29.6 | 86/97% | 0 | MTP |
| 2026-12-19 | `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 1024 | 1 | 6659.5 | 256.1 | 153.8 | 3.94 | 37.4 | 37.8 | 60/69% | 0 | MTP |
| 2026-12-19 | `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 4096 | 1 | 9362.9 | 210.8 | 437.5 | 4.78 | 38.0 | 39.3 | 70/97% | 0 | MTP |
| 2026-12-19 | `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 32768 | 1 | 6846.9 | 330.7 | 4785.8 | 3.05 | 38.6 | 40.0 | 94/100% | 0 | MTP |

> Note: 8 legacy/verification row(s) marked `valid: false` in `results.jsonl` are preserved for auditability and excluded from the tables above.
