> 🌐 **English** · [한국어](../docs/ko/results/by-model.md) · [日本語](../docs/ja/results/by-model.md)

# Benchmark History by Model

## `Inkling-2-Mini-oQ4e-mtp`

- quant: `oQ4e-mtp` · size: `16.5 GB` · ctx: `1M`

| date | version | profile | prompt | batch | PP tok/s | TG tok/s | TTFT ms | TPOT ms | peak GB | phys GB | GPU% | therm | flags | notes |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---|
| 2026-12-18 | 0.8.5 | code_python | 1024 | 1 | 3088.2 | 86.6 | 331.6 | 11.63 | 18.2 | 24.1 | 94/100% | 0 | MTP | baseline code scenario (1k/4k/32k) |
| 2026-12-18 | 0.8.5 | code_python | 4096 | 1 | 4269.5 | 127.4 | 959.4 | 7.91 | 19.7 | 26.1 | 67/100% | 0 | MTP | baseline code scenario (1k/4k/32k) |
| 2026-12-18 | 0.8.5 | code_python | 32768 | 1 | 4065.9 | 138.0 | 8059.2 | 7.30 | 20.7 | 27.6 | 94/100% | 0 | MTP | baseline code scenario (1k/4k/32k) |
| 2026-12-18 | 0.8.5 | novel_ko | 4096 | 1 | 4162.7 | 75.0 | 984.0 | 13.45 | 19.9 | 26.1 | 74/100% | 0 | MTP | Korean context scenario (4k) |
| 2026-12-18 | 0.8.6 | code_python | 1024 | 1 | 1780.9 | 105.8 | 575.0 | 9.53 | 18.2 | 19.1 | 92/100% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.6 full re-benchmark |
| 2026-12-18 | 0.8.6 | code_python | 4096 | 1 | 3406.8 | 131.2 | 1202.3 | 7.68 | 19.7 | 20.9 | 67/100% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.6 full re-benchmark |
| 2026-12-18 | 0.8.6 | code_python | 32768 | 1 | 4257.4 | 138.0 | 7696.7 | 7.30 | 20.7 | 22.1 | 97/100% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.6 full re-benchmark |
| 2026-12-18 | 0.8.6 | novel_ko | 4096 | 1 | 4525.0 | 81.5 | 905.2 | 12.37 | 19.9 | 21.1 | 92/100% | 0 | MTP | Korean context scenario (4k); oMLX 0.8.6 full re-benchmark |

## `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp`

- quant: `oQ4e-mtp` · size: `57.1 GB` · ctx: `1M`

| date | version | profile | prompt | batch | PP tok/s | TG tok/s | TTFT ms | TPOT ms | peak GB | phys GB | GPU% | therm | flags | notes |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---|
| 2026-12-18 | 0.8.6 | code_python | 1024 | 1 | 3634.1 | 116.5 | 281.8 | 8.65 | 56.5 | 57.6 | 91/95% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.6 NemoChonk baseline |
| 2026-12-18 | 0.8.6 | code_python | 4096 | 1 | 4666.6 | 129.7 | 877.7 | 7.77 | 57.8 | 60.8 | 94/100% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.6 NemoChonk baseline |
| 2026-12-18 | 0.8.6 | code_python | 32768 | 1 | 4970.9 | 134.7 | 6591.9 | 7.48 | 58.1 | 61.1 | 82/100% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.6 NemoChonk baseline |
| 2026-12-18 | 0.8.6 | novel_ko | 4096 | 1 | 4716.2 | 85.8 | 868.5 | 11.75 | 57.9 | 61.3 | 92/100% | 0 | MTP | Korean context scenario (4k); oMLX 0.8.6 NemoChonk baseline |
| 2026-12-18 | 0.8.6 | code_python | 65536 | 1 | 4903.2 | 145.7 | 13365.9 | 6.92 | 58.6 | 62.1 | 94/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.6 NemoChonk long-context + accuracy |
| 2026-12-18 | 0.8.6 | code_python | 131072 | 1 | 4723.5 | 164.4 | 27748.9 | 6.13 | 59.3 | 63.0 | 92/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.6 NemoChonk long-context + accuracy |

## `Qwen3.6-35B-A3B-oQ8e-mtp`

- quant: `oQ8e-mtp` · size: `37.8 GB` · ctx: `256k`

| date | version | profile | prompt | batch | PP tok/s | TG tok/s | TTFT ms | TPOT ms | peak GB | phys GB | GPU% | therm | flags | notes |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---|
| 2026-12-18 | 0.8.5 | code_python | 1024 | 1 | 6121.3 | 251.0 | 167.3 | 4.02 | 37.3 | 42.5 | 78/80% | 0 | MTP | baseline code scenario (1k/4k/32k) |
| 2026-12-18 | 0.8.5 | code_python | 4096 | 1 | 8855.1 | 214.6 | 462.6 | 4.70 | 37.8 | 43.9 | 88/97% | 0 | MTP | baseline code scenario (1k/4k/32k) |
| 2026-12-18 | 0.8.5 | code_python | 32768 | 1 | 6637.1 | 236.0 | 4937.1 | 4.27 | 38.4 | 44.8 | 95/100% | 0 | MTP | baseline code scenario (1k/4k/32k) |
| 2026-12-18 | 0.8.5 | novel_ko | 4096 | 1 | 8810.1 | 335.2 | 464.9 | 3.01 | 37.9 | 43.0 | 81/89% | 0 | MTP | Korean context scenario (4k) |
| 2026-12-18 | 0.8.6 | code_python | 1024 | 1 | 1370.1 | 264.1 | 747.4 | 3.82 | 37.4 | 37.6 | 37/88% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.6 full re-benchmark |
| 2026-12-18 | 0.8.6 | code_python | 4096 | 1 | 4050.8 | 214.5 | 1011.1 | 4.70 | 38.0 | 38.5 | 47/97% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.6 full re-benchmark |
| 2026-12-18 | 0.8.6 | code_python | 32768 | 1 | 6867.3 | 301.9 | 4771.6 | 3.34 | 38.6 | 39.8 | 87/100% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.6 full re-benchmark |
| 2026-12-18 | 0.8.6 | novel_ko | 4096 | 1 | 9234.0 | 237.4 | 443.6 | 4.25 | 38.1 | 38.5 | 79/96% | 0 | MTP | Korean context scenario (4k); oMLX 0.8.6 full re-benchmark |

## `Qwen3.8-27B-oQ8e-mtp`

- quant: `oQ8e-mtp` · size: `29.3 GB` · ctx: `256k`

| date | version | profile | prompt | batch | PP tok/s | TG tok/s | TTFT ms | TPOT ms | peak GB | phys GB | GPU% | therm | flags | notes |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---|
| 2026-12-18 | 0.8.5 | code_python | 1024 | 1 | 1792.8 | 79.8 | 571.2 | 12.62 | 29.8 | 35.8 | 94/100% | 0 | MTP, A8 | baseline code scenario (1k/4k/32k) |
| 2026-12-18 | 0.8.5 | code_python | 4096 | 1 | 1947.2 | 68.1 | 2103.5 | 14.80 | 30.9 | 37.5 | 97/100% | 0 | MTP, A8 | baseline code scenario (1k/4k/32k) |
| 2026-12-18 | 0.8.5 | code_python | 32768 | 1 | 1683.1 | 130.6 | 19469.2 | 7.72 | 32.8 | 39.7 | 99/100% | 0 | MTP, A8 | baseline code scenario (1k/4k/32k) |
| 2026-12-18 | 0.8.5 | novel_ko | 4096 | 1 | 1926.7 | 51.4 | 2125.9 | 19.60 | 31.0 | 37.7 | 95/100% | 0 | MTP, A8 | Korean context scenario (4k) |
| 2026-12-18 | 0.8.5 | code_python | 65536 | 1 | 1412.3 | 66.4 | 46403.1 | 15.18 | 35.2 | 42.0 | 97/100% | 0 | MTP, A8 | long-context sweep (64k/128k) |
| 2026-12-18 | 0.8.5 | code_python | 131072 | 1 | 1065.1 | 65.9 | 123064.6 | 15.30 | 39.8 | 46.5 | 99/100% | 2 | MTP, A8 | long-context sweep (64k/128k) |
| 2026-12-18 | 0.8.6 | code_python | 1024 | 1 | 1858.2 | 90.8 | 551.1 | 11.10 | 30.2 | 31.2 | 92/100% | 0 | MTP, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.6 full re-benchmark |
| 2026-12-18 | 0.8.6 | code_python | 4096 | 1 | 1980.1 | 68.5 | 2068.6 | 14.70 | 31.3 | 32.6 | 94/100% | 0 | MTP, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.6 full re-benchmark |
| 2026-12-18 | 0.8.6 | code_python | 32768 | 1 | 1698.0 | 129.8 | 19298.5 | 7.76 | 33.2 | 34.8 | 98/100% | 0 | MTP, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.6 full re-benchmark |
| 2026-12-18 | 0.8.6 | novel_ko | 4096 | 1 | 1961.0 | 54.9 | 2088.7 | 18.36 | 31.5 | 32.6 | 94/100% | 0 | MTP, A8 | Korean context scenario (4k); oMLX 0.8.6 full re-benchmark |

## `Qwen3.8-Flash-Next-oQ4e-mtp`

- quant: `oQ4e-mtp` · size: `105.3 GB` · ctx: `192k`

| date | version | profile | prompt | batch | PP tok/s | TG tok/s | TTFT ms | TPOT ms | peak GB | phys GB | GPU% | therm | flags | notes |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---|
| 2026-12-18 | 0.8.5 | code_python | 1024 | 1 | 1041.3 | 131.9 | 983.4 | 7.64 | 71.7 | 77.7 | 69/93% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k) |
| 2026-12-18 | 0.8.5 | code_python | 4096 | 1 | 1810.6 | 128.3 | 2262.2 | 7.86 | 72.1 | 78.7 | 57/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k) |
| 2026-12-18 | 0.8.5 | code_python | 32768 | 1 | 3639.7 | 130.7 | 9002.9 | 7.71 | 74.8 | 82.6 | 72/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k) |
| 2026-12-18 | 0.8.5 | novel_ko | 4096 | 1 | 1235.7 | 96.8 | 3314.7 | 10.41 | 72.2 | 78.8 | 48/100% | 0 | MTP, PLE-SSD, A8 | Korean context scenario (4k) |
| 2026-12-18 | 0.8.5 | code_python | 65536 | 1 | 3338.2 | 115.7 | 19632.2 | 8.71 | 75.9 | 84.2 | 60/100% | 0 | MTP, PLE-SSD, A8 | long-context sweep (64k/128k) |
| 2026-12-18 | 0.8.5 | code_python | 131072 | 1 | 2307.2 | 96.9 | 56808.8 | 10.41 | 78.1 | 86.8 | 46/100% | 0 | MTP, PLE-SSD, A8 | long-context sweep (64k/128k) |
| 2026-12-18 | 0.8.6 | code_python | 1024 | 1 | 2006.5 | 148.5 | 510.3 | 6.79 | 71.9 | 72.2 | 78/95% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.6 full re-benchmark |
| 2026-12-18 | 0.8.6 | code_python | 4096 | 1 | 2097.0 | 125.6 | 1953.3 | 8.03 | 72.3 | 73.7 | 63/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.6 full re-benchmark |
| 2026-12-18 | 0.8.6 | code_python | 32768 | 1 | 4270.5 | 100.0 | 7673.0 | 10.08 | 74.7 | 77.3 | 82/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.6 full re-benchmark |
| 2026-12-18 | 0.8.6 | novel_ko | 4096 | 1 | 2766.5 | 111.4 | 1480.6 | 9.05 | 72.4 | 73.9 | 79/100% | 0 | MTP, PLE-SSD, A8 | Korean context scenario (4k); oMLX 0.8.6 full re-benchmark |
| 2026-12-18 | 0.8.6 | code_python | 1024 | 1 | 1985.0 | 155.2 | 515.9 | 6.49 | 71.9 | 73.4 | 76/95% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.6 Flash-Next oQ4e vs oQ4h comparison |
| 2026-12-18 | 0.8.6 | code_python | 4096 | 1 | 3643.5 | 142.1 | 1124.2 | 7.09 | 72.3 | 74.8 | 64/99% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.6 Flash-Next oQ4e vs oQ4h comparison |
| 2026-12-18 | 0.8.6 | code_python | 32768 | 1 | 4981.6 | 143.9 | 6577.8 | 7.00 | 74.7 | 78.3 | 93/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.6 Flash-Next oQ4e vs oQ4h comparison |
| 2026-12-18 | 0.8.6 | novel_ko | 4096 | 1 | 2763.9 | 103.7 | 1482.0 | 9.72 | 72.4 | 74.9 | 76/100% | 0 | MTP, PLE-SSD, A8 | Korean context scenario (4k); oMLX 0.8.6 Flash-Next oQ4e vs oQ4h comparison |
| 2026-12-18 | 0.8.6 | code_python | 65536 | 1 | 5114.8 | 123.5 | 12812.9 | 8.16 | 75.7 | 79.6 | 84/100% | 0 | MTP, PLE-SSD, A8 | long-context sweep (64k/128k); oMLX 0.8.6 Flash-Next oQ4e vs oQ4h comparison |
| 2026-12-18 | 0.8.6 | code_python | 131072 | 1 | 5199.5 | 102.4 | 25208.4 | 9.84 | 77.7 | 82.0 | 91/100% | 0 | MTP, PLE-SSD, A8 | long-context sweep (64k/128k); oMLX 0.8.6 Flash-Next oQ4e vs oQ4h comparison |

## `Qwen3.8-Flash-Next-oQ4h-mtp`

- quant: `oQ4h-mtp` · size: `105.2 GB` · ctx: `192k`

| date | version | profile | prompt | batch | PP tok/s | TG tok/s | TTFT ms | TPOT ms | peak GB | phys GB | GPU% | therm | flags | notes |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---|
| 2026-12-18 | 0.8.6 | code_python | 1024 | 1 | 1955.2 | 130.8 | 523.7 | 7.70 | 72.9 | 74.8 | 85/100% | 0 | MTP, PLE-SSD | baseline code scenario (1k/4k/32k); oMLX 0.8.6 Flash-Next oQ4e vs oQ4h comparison (clean rerun) |
| 2026-12-18 | 0.8.6 | code_python | 4096 | 1 | 3131.9 | 116.1 | 1307.8 | 8.68 | 73.1 | 75.9 | 90/100% | 0 | MTP, PLE-SSD | baseline code scenario (1k/4k/32k); oMLX 0.8.6 Flash-Next oQ4e vs oQ4h comparison (clean rerun) |
| 2026-12-18 | 0.8.6 | code_python | 32768 | 1 | 4166.2 | 125.5 | 7865.3 | 8.03 | 75.7 | 79.6 | 98/100% | 0 | MTP, PLE-SSD | baseline code scenario (1k/4k/32k); oMLX 0.8.6 Flash-Next oQ4e vs oQ4h comparison (clean rerun) |
| 2026-12-18 | 0.8.6 | novel_ko | 4096 | 1 | 2694.5 | 87.7 | 1520.1 | 11.50 | 73.2 | 76.0 | 86/100% | 0 | MTP, PLE-SSD | Korean context scenario (4k); oMLX 0.8.6 Flash-Next oQ4e vs oQ4h comparison (clean rerun) |
| 2026-12-18 | 0.8.6 | code_python | 65536 | 1 | 4171.1 | 113.9 | 15711.8 | 8.85 | 76.8 | 80.9 | 97/100% | 0 | MTP, PLE-SSD | long-context 64k only (128k blocked by prefill memory guard on oQ4h); Flash-Next oQ4h long-ctx 64k (128k exceeds prefill guard) |

## `Qwen4-35B-A3B-oQ4e-mtp`

- quant: `oQ4e-mtp` · size: `34.4 GB` · ctx: `1M`

| date | version | profile | prompt | batch | PP tok/s | TG tok/s | TTFT ms | TPOT ms | peak GB | phys GB | GPU% | therm | flags | notes |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---|
| 2026-12-18 | 0.8.5 | code_python | 1024 | 1 | 1240.6 | 194.9 | 825.4 | 5.17 | 22.0 | 28.1 | 60/92% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k) |
| 2026-12-18 | 0.8.5 | code_python | 4096 | 1 | 2216.7 | 171.2 | 1847.8 | 5.89 | 22.3 | 28.6 | 50/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k) |
| 2026-12-18 | 0.8.5 | code_python | 32768 | 1 | 5708.8 | 254.6 | 5739.9 | 3.96 | 24.3 | 31.1 | 66/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k) |
| 2026-12-18 | 0.8.5 | novel_ko | 4096 | 1 | 1614.2 | 143.7 | 2537.5 | 7.01 | 22.3 | 28.6 | 44/100% | 0 | MTP, PLE-SSD, A8 | Korean context scenario (4k) |
| 2026-12-18 | 0.8.6 | code_python | 1024 | 1 | 1343.3 | 204.5 | 762.3 | 4.93 | 22.2 | 22.3 | 57/93% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.6 full re-benchmark |
| 2026-12-18 | 0.8.6 | code_python | 4096 | 1 | 3346.6 | 193.3 | 1223.9 | 5.21 | 22.4 | 23.4 | 51/97% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.6 full re-benchmark |
| 2026-12-18 | 0.8.6 | code_python | 32768 | 1 | 8221.4 | 189.8 | 3985.7 | 5.31 | 24.3 | 25.8 | 86/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.6 full re-benchmark |
| 2026-12-18 | 0.8.6 | novel_ko | 4096 | 1 | 4818.7 | 133.9 | 850.0 | 7.53 | 22.5 | 23.5 | 74/95% | 0 | MTP, PLE-SSD, A8 | Korean context scenario (4k); oMLX 0.8.6 full re-benchmark |

## `Qwen4-35B-A3B-oQ6e-mtp`

- quant: `oQ6e-mtp` · size: `47.6 GB` · ctx: `1M`

| date | version | profile | prompt | batch | PP tok/s | TG tok/s | TTFT ms | TPOT ms | peak GB | phys GB | GPU% | therm | flags | notes |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---|
| 2026-12-18 | 0.8.5 | code_python | 1024 | 1 | 1187.4 | 188.4 | 862.4 | 5.35 | 29.8 | 35.9 | 56/90% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k) |
| 2026-12-18 | 0.8.5 | code_python | 4096 | 1 | 2159.1 | 172.0 | 1897.1 | 5.86 | 30.1 | 36.5 | 51/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k) |
| 2026-12-18 | 0.8.5 | code_python | 32768 | 1 | 5383.3 | 259.7 | 6087.0 | 3.88 | 32.4 | 38.9 | 75/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k) |
| 2026-12-18 | 0.8.5 | novel_ko | 4096 | 1 | 1569.9 | 133.5 | 2609.1 | 7.55 | 30.2 | 36.0 | 32/96% | 0 | MTP, PLE-SSD, A8 | Korean context scenario (4k) |
| 2026-12-18 | 0.8.5 | code_python | 65536 | 1 | 5433.7 | 178.6 | 12061.0 | 5.64 | 33.3 | 40.3 | 69/100% | 0 | MTP, PLE-SSD, A8 | long-context sweep (64k/128k) |
| 2026-12-18 | 0.8.5 | code_python | 131072 | 1 | 8319.4 | 147.3 | 15754.9 | 6.84 | 35.2 | 42.7 | 86/100% | 0 | MTP, PLE-SSD, A8 | long-context sweep (64k/128k) |
| 2026-12-18 | 0.8.6 | code_python | 1024 | 1 | 722.3 | 171.7 | 1417.7 | 5.87 | 30.0 | 30.6 | 36/88% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.6 full re-benchmark |
| 2026-12-18 | 0.8.6 | code_python | 4096 | 1 | 2695.1 | 185.6 | 1519.8 | 5.43 | 30.2 | 31.2 | 42/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.6 full re-benchmark |
| 2026-12-18 | 0.8.6 | code_python | 32768 | 1 | 6775.7 | 226.3 | 4836.1 | 4.45 | 32.1 | 33.7 | 72/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.6 full re-benchmark |
| 2026-12-18 | 0.8.6 | novel_ko | 4096 | 1 | 4545.5 | 154.8 | 901.1 | 6.51 | 30.3 | 31.4 | 70/95% | 0 | MTP, PLE-SSD, A8 | Korean context scenario (4k); oMLX 0.8.6 full re-benchmark |

## `Qwen4-35B-A3B-oQ8e-mtp`

- quant: `oQ8e-mtp` · size: `60.7 GB` · ctx: `1M`

| date | version | profile | prompt | batch | PP tok/s | TG tok/s | TTFT ms | TPOT ms | peak GB | phys GB | GPU% | therm | flags | notes |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---|
| 2026-12-18 | 0.8.5 | code_python | 1024 | 1 | 1247.7 | 186.1 | 820.7 | 5.42 | 37.4 | 43.6 | 58/93% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k) |
| 2026-12-18 | 0.8.5 | code_python | 4096 | 1 | 2233.1 | 151.9 | 1834.2 | 6.63 | 37.7 | 43.7 | 45/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k) |
| 2026-12-18 | 0.8.5 | code_python | 32768 | 1 | 5421.9 | 218.4 | 6043.7 | 4.61 | 39.8 | 46.7 | 69/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k) |
| 2026-12-18 | 0.8.5 | novel_ko | 4096 | 1 | 1558.8 | 118.6 | 2627.7 | 8.50 | 37.8 | 43.4 | 31/96% | 0 | MTP, PLE-SSD, A8 | Korean context scenario (4k) |
| 2026-12-18 | 0.8.5 | code_python | 65536 | 1 | 5534.3 | 165.6 | 11841.7 | 6.08 | 40.7 | 48.1 | 71/100% | 0 | MTP, PLE-SSD, A8 | long-context sweep (64k/128k) |
| 2026-12-18 | 0.8.5 | code_python | 131072 | 1 | 8574.9 | 142.0 | 15285.5 | 7.10 | 42.8 | 50.5 | 97/100% | 0 | MTP, PLE-SSD, A8 | long-context sweep (64k/128k) |
| 2026-12-18 | 0.8.6 | code_python | 1024 | 1 | 1770.3 | 203.0 | 578.4 | 4.97 | 37.6 | 38.5 | 61/89% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.6 full re-benchmark |
| 2026-12-18 | 0.8.6 | code_python | 4096 | 1 | 5168.1 | 163.5 | 792.6 | 6.16 | 37.9 | 38.9 | 73/96% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.6 full re-benchmark |
| 2026-12-18 | 0.8.6 | code_python | 32768 | 1 | 7003.3 | 223.1 | 4678.9 | 4.52 | 39.7 | 41.4 | 74/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.6 full re-benchmark |
| 2026-12-18 | 0.8.6 | novel_ko | 4096 | 1 | 4396.0 | 124.0 | 931.8 | 8.13 | 37.9 | 39.1 | 65/94% | 0 | MTP, PLE-SSD, A8 | Korean context scenario (4k); oMLX 0.8.6 full re-benchmark |

## `gemma-4-26B-A4B-it-oQ8e-mtp`

- quant: `oQ8e-mtp` · size: `28.2 GB` · ctx: `256k`

| date | version | profile | prompt | batch | PP tok/s | TG tok/s | TTFT ms | TPOT ms | peak GB | phys GB | GPU% | therm | flags | notes |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---|
| 2026-12-18 | 0.8.5 | code_python | 1024 | 1 | 5723.6 | 189.8 | 178.9 | 5.31 | 27.7 | 34.0 | 74/81% | 0 | MTP | baseline code scenario (1k/4k/32k) |
| 2026-12-18 | 0.8.5 | code_python | 4096 | 1 | 6215.7 | 137.0 | 659.0 | 7.36 | 28.4 | 34.8 | 79/89% | 0 | MTP | baseline code scenario (1k/4k/32k) |
| 2026-12-18 | 0.8.5 | code_python | 32768 | 1 | 5106.0 | 114.9 | 6417.5 | 8.77 | 29.6 | 36.3 | 90/97% | 0 | MTP | baseline code scenario (1k/4k/32k) |
| 2026-12-18 | 0.8.5 | novel_ko | 4096 | 1 | 6181.8 | 135.4 | 662.6 | 7.44 | 28.0 | 34.3 | 61/88% | 0 | MTP | Korean context scenario (4k) |
| 2026-12-18 | 0.8.6 | code_python | 1024 | 1 | 6769.7 | 188.4 | 151.3 | 5.35 | 27.7 | 28.9 | 85/88% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.6 full re-benchmark |
| 2026-12-18 | 0.8.6 | code_python | 4096 | 1 | 4915.5 | 94.1 | 833.3 | 10.71 | 28.5 | 30.0 | 79/98% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.6 full re-benchmark |
| 2026-12-18 | 0.8.6 | code_python | 32768 | 1 | 6381.7 | 113.5 | 5134.7 | 8.88 | 29.1 | 30.5 | 95/100% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.6 full re-benchmark |
| 2026-12-18 | 0.8.6 | novel_ko | 4096 | 1 | 7847.3 | 106.2 | 522.0 | 9.49 | 28.4 | 29.0 | 87/97% | 0 | MTP | Korean context scenario (4k); oMLX 0.8.6 full re-benchmark |
