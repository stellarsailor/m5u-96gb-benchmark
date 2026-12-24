> 🌐 **English** · [한국어](../docs/ko/results/latest.md) · [日本語](../docs/ja/results/latest.md)

# Latest Benchmark Results — oMLX 0.8.9

- **Host**: `mac-studio` (M5 Ultra, 96GB)
- **Stack**: oMLX `0.8.9` (build `4515`) · macOS `27.3.1` · mlx `0.32.5` · mlx-lm `0.32.3.dev8+g0d4d3d04f` · mlx-vlm `0.8.1`
- **Baseline**: `gen_len=128`, isolated via `gateway /v1/bench` FIFO + resident-model cleanup

## Leaderboard (Single Request — `PP / TG` tok/s)

| model | quant | size GB | ctx | flags | code 1k | code 4k | code 32k | code 64k | code 128k | novel_ko 4k | peak GB |
|---|---|---:|---:|---|---|---|---|---|---|---|---:|
| `muse-glimmer-1.5-splash` | Q8_0 | 29.5 | 1M | no-MTP | 1891.8 / **109.3** | 2022.6 / **260.7** | 1886.6 / **233.5** | 1762.7 / **239.6** | 1532.7 / **221.3** | 2029.7 / **331.4** | 34.0 |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | oQ8e-mtp | 37.8 | 256k | MTP | 6681.9 / **266.3** | 9385.3 / **227.4** | 6829.3 / **335.8** | 5444.8 / **206.6** | 3676.9 / **184.8** | 9227.3 / **221.0** | 40.8 |
| `Qwen3.8-Flash-Next-UD-IQ4_XS` | Q4_XS | 88.1 | 256k | no-MTP | 3875.4 / **211.9** | 4730.4 / **197.9** | 5027.8 / **219.2** | 4887.3 / **145.3** | 4820.3 / **146.3** | 4372.6 / **102.1** | 67.8 |
| `Qwen4-35B-A3B-oQ8e-mtp` | oQ8e-mtp | 60.7 | 1M | MTP, PLE-SSD, A8 | 2232.6 / **197.9** | 4440.1 / **168.2** | 8219.5 / **235.0** | 8751.3 / **182.1** | 9044.5 / **155.1** | 3476.5 / **121.5** | 42.3 |
| `Inkling-2-Mini-UD-Q8_K_XL` | Q8_K_XL | 21.9 | 1010000 | no-MTP | 5989.4 / **190.0** | 6920.5 / **165.7** | 6641.9 / **158.0** | 5877.1 / **143.5** | 4732.9 / **150.5** | 7166.0 / **174.4** | 24.0 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | oQ4e-mtp | 105.3 | 192k | MTP, PLE-SSD, A8 | 1756.8 / **139.4** | 2974.3 / **143.5** | 4972.7 / **137.9** | 5046.1 / **128.5** | 5178.9 / **106.3** | 2571.4 / **107.7** | 77.7 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | oQ4e-mtp | 57.1 | 1M | MTP | 3591.5 / **137.7** | 3843.7 / **135.4** | 4551.9 / **149.7** | 4577.7 / **187.4** | 4375.0 / **217.9** | 4624.7 / **167.9** | 59.5 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | oQ8e-mtp | 28.2 | 256k | MTP | 6864.6 / **163.7** | 7864.8 / **121.0** | 6410.2 / **115.3** | 5164.5 / **86.4** | 3715.8 / **61.5** | 7835.3 / **96.4** | 31.0 |
| `Qwen3.8-27B-oQ8e-mtp` | oQ8e-mtp | 29.3 | 256k | MTP, A8 | 1724.7 / **85.6** | 1989.2 / **64.7** | 1701.4 / **151.5** | 1428.5 / **67.8** | 1076.3 / **68.9** | 1962.5 / **56.7** | 40.2 |

## Detailed Measurements (oMLX 0.8.9)

> `peak GB`: MLX active peak · `phys GB`: OS process physical footprint peak · `GPU%`: avg/max · `therm`: macOS thermal pressure max (`0` = nominal)

| date | model | profile | prompt | batch | PP tok/s | TG tok/s | TTFT ms | TPOT ms | peak GB | phys GB | GPU% | therm | flags |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 2026-12-23 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 65536 | 1 | 4577.7 | 187.4 | 14316.4 | 5.38 | 58.8 | 60.4 | 94/100% | 0 | MTP |
| 2026-12-23 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 131072 | 1 | 4375.0 | 217.9 | 29959.6 | 4.63 | 59.5 | 61.6 | 96/100% | 0 | MTP |
| 2026-12-23 | `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 65536 | 1 | 5444.8 | 206.6 | 12036.4 | 4.88 | 39.4 | 40.6 | 97/100% | 0 | MTP |
| 2026-12-23 | `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 131072 | 1 | 3676.9 | 184.8 | 35647.5 | 5.45 | 40.8 | 42.3 | 99/100% | 0 | MTP |
| 2026-12-23 | `Qwen3.8-27B-oQ8e-mtp` | code_python | 65536 | 1 | 1428.5 | 67.8 | 45877.8 | 14.87 | 35.6 | 37.3 | 99/100% | 0 | MTP, A8 |
| 2026-12-23 | `Qwen3.8-27B-oQ8e-mtp` | code_python | 131072 | 1 | 1076.3 | 68.9 | 121785.1 | 14.63 | 40.2 | 41.4 | 99/100% | 0 | MTP, A8 |
| 2026-12-23 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 65536 | 1 | 5046.1 | 128.5 | 12987.4 | 7.84 | 75.9 | 79.0 | 93/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-23 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 131072 | 1 | 5178.9 | 106.3 | 25309.0 | 9.48 | 77.7 | 81.1 | 91/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-23 | `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 65536 | 1 | 8751.3 | 182.1 | 7488.7 | 5.54 | 40.7 | 42.5 | 91/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-23 | `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 131072 | 1 | 9044.5 | 155.1 | 14491.9 | 6.50 | 42.3 | 44.6 | 96/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-23 | `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 65536 | 1 | 5164.5 | 86.4 | 12689.7 | 11.67 | 29.5 | 31.3 | 71/100% | 0 | MTP |
| 2026-12-23 | `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 131072 | 1 | 3715.8 | 61.5 | 35274.2 | 16.39 | 31.0 | 32.4 | 83/100% | 0 | MTP |
| 2026-12-23 | `Qwen3.8-Flash-Next-UD-IQ4_XS` | code_python | 131128 | 1 | 4820.3 | 146.3 | 27203.3 | 6.89 | 65.9 | 0.5 | 95/100% | 0 | no-MTP |
| 2026-12-23 | `Qwen3.8-Flash-Next-UD-IQ4_XS` | code_python | 200073 | 1 | 4795.2 | 162.4 | 41723.9 | 6.20 | 67.8 | 0.6 | 97/100% | 0 | no-MTP |
| 2026-12-23 | `Inkling-2-Mini-UD-Q8_K_XL` | code_python | 65618 | 1 | 5877.1 | 143.5 | 11165.0 | 7.03 | 21.7 | 0.9 | 99/100% | 1 | no-MTP |
| 2026-12-23 | `Inkling-2-Mini-UD-Q8_K_XL` | code_python | 131154 | 1 | 4732.9 | 150.5 | 27711.4 | 6.70 | 24.0 | 0.9 | 98/100% | 1 | no-MTP |
| 2026-12-23 | `Qwen3.8-Flash-Next-UD-IQ4_XS` | code_python | 65592 | 1 | 4887.3 | 145.3 | 13421.0 | 6.94 | 65.1 | 1.1 | 93/100% | 0 | no-MTP |
| 2026-12-23 | `Inkling-2-Mini-UD-Q8_K_XL` | code_python | 1024 | 1 | 5989.4 | 190.0 | 171.0 | 5.30 | 20.5 | 0.3 | 96/100% | 0 | no-MTP |
| 2026-12-23 | `Inkling-2-Mini-UD-Q8_K_XL` | code_python | 4096 | 1 | 6920.5 | 165.7 | 591.9 | 6.08 | 20.8 | 0.3 | 98/100% | 0 | no-MTP |
| 2026-12-23 | `Inkling-2-Mini-UD-Q8_K_XL` | code_python | 32850 | 1 | 6641.9 | 158.0 | 4945.9 | 6.38 | 21.5 | 0.3 | 95/100% | 0 | no-MTP |
| 2026-12-23 | `Inkling-2-Mini-UD-Q8_K_XL` | novel_ko | 4096 | 1 | 7166.0 | 174.4 | 571.6 | 5.78 | 20.7 | 0.3 | 94/100% | 0 | no-MTP |
| 2026-12-23 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 1024 | 1 | 3591.5 | 137.7 | 285.1 | 7.32 | 56.9 | 56.9 | 56/64% | 0 | MTP |
| 2026-12-23 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 4096 | 1 | 3843.7 | 135.4 | 1065.6 | 7.44 | 58.2 | 58.7 | 91/97% | 0 | MTP |
| 2026-12-23 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 32768 | 1 | 4551.9 | 149.7 | 7198.7 | 6.73 | 58.4 | 59.7 | 97/100% | 0 | MTP |
| 2026-12-23 | `Qwen3.6-35B-A3B-oQ8e-mtp` | novel_ko | 4096 | 1 | 9227.3 | 221.0 | 443.9 | 4.56 | 38.1 | 38.5 | 66/93% | 0 | MTP |
| 2026-12-23 | `Qwen3.8-27B-oQ8e-mtp` | code_python | 1024 | 1 | 1724.7 | 85.6 | 593.7 | 11.78 | 30.2 | 31.5 | 92/100% | 0 | MTP, A8 |
| 2026-12-23 | `Qwen3.8-27B-oQ8e-mtp` | code_python | 4096 | 1 | 1989.2 | 64.7 | 2059.1 | 15.57 | 31.3 | 32.4 | 96/100% | 0 | MTP, A8 |
| 2026-12-23 | `Qwen3.8-27B-oQ8e-mtp` | code_python | 32768 | 1 | 1701.4 | 151.5 | 19259.5 | 6.65 | 33.2 | 34.7 | 99/100% | 0 | MTP, A8 |
| 2026-12-23 | `Qwen3.8-27B-oQ8e-mtp` | novel_ko | 4096 | 1 | 1962.5 | 56.7 | 2087.1 | 17.77 | 31.5 | 32.6 | 96/100% | 0 | MTP, A8 |
| 2026-12-23 | `Qwen3.8-Flash-Next-UD-IQ4_XS` | code_python | 1024 | 1 | 3875.4 | 211.9 | 264.2 | 4.76 | 64.3 | 0.5 | 28/80% | 0 | no-MTP |
| 2026-12-23 | `Qwen3.8-Flash-Next-UD-IQ4_XS` | code_python | 4096 | 1 | 4730.4 | 197.9 | 865.9 | 5.09 | 64.3 | 0.5 | 47/100% | 0 | no-MTP |
| 2026-12-23 | `Qwen3.8-Flash-Next-UD-IQ4_XS` | code_python | 32822 | 1 | 5027.8 | 219.2 | 6528.1 | 4.60 | 64.8 | 0.6 | 88/100% | 0 | no-MTP |
| 2026-12-23 | `Qwen3.8-Flash-Next-UD-IQ4_XS` | novel_ko | 4096 | 1 | 4372.6 | 102.1 | 936.7 | 9.87 | 64.2 | 0.5 | 43/100% | 0 | no-MTP |
| 2026-12-23 | `Qwen3.8-Flash-Next-oQ4e-mtp` | novel_ko | 4096 | 1 | 2571.4 | 107.7 | 1592.9 | 9.36 | 72.5 | 73.9 | 73/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-23 | `muse-glimmer-1.5-splash` | code_python | 1024 | 1 | 1891.8 | 109.3 | 541.3 | 9.22 | 32.6 | 0.7 | 99/100% | 0 | no-MTP |
| 2026-12-23 | `muse-glimmer-1.5-splash` | code_python | 4096 | 1 | 2022.6 | 260.7 | 2025.1 | 3.87 | 32.7 | 0.7 | 99/100% | 0 | no-MTP |
| 2026-12-23 | `muse-glimmer-1.5-splash` | code_python | 32806 | 1 | 1886.6 | 233.5 | 17388.7 | 4.32 | 33.1 | 0.7 | 99/100% | 0 | no-MTP |
| 2026-12-23 | `muse-glimmer-1.5-splash` | novel_ko | 4096 | 1 | 2029.7 | 331.4 | 2018.0 | 3.04 | 32.7 | 0.5 | 99/100% | 0 | no-MTP |
| 2026-12-23 | `muse-glimmer-1.5-splash` | code_python | 65574 | 1 | 1762.7 | 239.6 | 37200.2 | 4.21 | 33.1 | 0.5 | 99/100% | 0 | no-MTP |
| 2026-12-23 | `muse-glimmer-1.5-splash` | code_python | 131110 | 1 | 1532.7 | 221.3 | 85543.4 | 4.56 | 34.0 | 0.5 | 99/100% | 2 | no-MTP |
| 2026-12-23 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | novel_ko | 4096 | 1 | 4624.7 | 167.9 | 885.7 | 6.00 | 58.2 | 59.4 | 88/100% | 0 | MTP |
| 2026-12-23 | `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 1024 | 1 | 6681.9 | 266.3 | 153.2 | 3.78 | 37.4 | 37.7 | 78/98% | 0 | MTP |
| 2026-12-23 | `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 4096 | 1 | 9385.3 | 227.4 | 436.4 | 4.43 | 38.0 | 39.3 | 64/97% | 0 | MTP |
| 2026-12-23 | `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 32768 | 1 | 6829.3 | 335.8 | 4798.1 | 3.00 | 38.6 | 39.9 | 94/100% | 0 | MTP |
| 2026-12-23 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 1024 | 1 | 1756.8 | 139.4 | 582.9 | 7.23 | 72.1 | 73.2 | 87/96% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-23 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 4096 | 1 | 2974.3 | 143.5 | 1377.1 | 7.03 | 72.1 | 73.7 | 80/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-23 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 32768 | 1 | 4972.7 | 137.9 | 6589.6 | 7.31 | 74.7 | 77.2 | 76/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-23 | `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 1024 | 1 | 2232.6 | 197.9 | 458.7 | 5.09 | 37.8 | 38.1 | 80/96% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-23 | `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 4096 | 1 | 4440.1 | 168.2 | 922.5 | 5.99 | 37.7 | 38.9 | 73/96% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-23 | `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 32768 | 1 | 8219.5 | 235.0 | 3986.6 | 4.29 | 39.7 | 41.2 | 82/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-23 | `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 1024 | 1 | 6864.6 | 163.7 | 149.2 | 6.16 | 27.7 | 29.0 | 88/88% | 0 | MTP |
| 2026-12-23 | `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 4096 | 1 | 7864.8 | 121.0 | 520.8 | 8.33 | 28.3 | 29.8 | 90/98% | 0 | MTP |
| 2026-12-23 | `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 32768 | 1 | 6410.2 | 115.3 | 5111.8 | 8.74 | 28.8 | 30.3 | 68/100% | 0 | MTP |
| 2026-12-23 | `gemma-4-26B-A4B-it-oQ8e-mtp` | novel_ko | 4096 | 1 | 7835.3 | 96.4 | 522.8 | 10.45 | 28.4 | 29.7 | 69/98% | 0 | MTP |
| 2026-12-23 | `Qwen4-35B-A3B-oQ8e-mtp` | novel_ko | 4096 | 1 | 3476.5 | 121.5 | 1178.2 | 8.30 | 38.0 | 39.3 | 62/96% | 0 | MTP, PLE-SSD, A8 |

> Note: 130 invalid/superseded row(s) marked `valid: false` in `results.jsonl` are preserved for auditability and excluded from the tables above.
