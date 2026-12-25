> 🌐 **English** · [한국어](../docs/ko/results/by-model.md) · [日本語](../docs/ja/results/by-model.md)

# Benchmark History by Model

## `Inkling-2-Mini-UD-Q8_K_XL`

- quant: `Q8_K_XL` · size: `21.9 GB` · ctx: `1010000`

| date | version | profile | prompt | batch | PP tok/s | TG tok/s | TTFT ms | TPOT ms | peak GB | phys GB | GPU% | therm | flags | notes |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---|
| 2026-12-23 | 0.8.9 | code_python | 65618 | 1 | 5877.1 | 143.5 | 11165.0 | 7.03 | 21.7 | 0.9 | 99/100% | 1 | no-MTP | long-context sweep (64k/128k); oMLX 0.8.9 fill-in quick bench |
| 2026-12-23 | 0.8.9 | code_python | 131154 | 1 | 4732.9 | 150.5 | 27711.4 | 6.70 | 24.0 | 0.9 | 98/100% | 1 | no-MTP | long-context sweep (64k/128k); oMLX 0.8.9 fill-in quick bench |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 5989.4 | 190.0 | 171.0 | 5.30 | 20.5 | 0.3 | 96/100% | 0 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 clean quick bench |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 6920.5 | 165.7 | 591.9 | 6.08 | 20.8 | 0.3 | 98/100% | 0 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 clean quick bench |
| 2026-12-23 | 0.8.9 | code_python | 32850 | 1 | 6641.9 | 158.0 | 4945.9 | 6.38 | 21.5 | 0.3 | 95/100% | 0 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 clean quick bench |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 7166.0 | 174.4 | 571.6 | 5.78 | 20.7 | 0.3 | 94/100% | 0 | no-MTP | Korean context scenario (4k); oMLX 0.8.9 clean quick bench |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 6003.7 | 157.6 | 170.6 | 6.40 | 20.5 | 0.8 | 94/100% | 0 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 7312.0 | 190.5 | 560.2 | 5.29 | 20.8 | 0.9 | 99/100% | 0 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 32850 | 1 | 6671.0 | 175.9 | 4924.3 | 5.73 | 21.5 | 0.8 | 99/100% | 0 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 7278.5 | 176.5 | 562.7 | 5.71 | 20.7 | 0.8 | 99/100% | 0 | no-MTP | Korean context scenario (4k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 65618 | 1 | 5902.0 | 170.9 | 11118.0 | 5.90 | 21.7 | 0.8 | 99/100% | 0 | no-MTP | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 131154 | 1 | 4748.6 | 149.1 | 27619.4 | 6.76 | 24.0 | 0.8 | 98/100% | 0 | no-MTP | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 5913.7 | 170.1 | 173.2 | 5.93 | 20.5 | 0.9 | 77/100% | 2 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 6934.7 | 180.7 | 590.7 | 5.58 | 20.8 | 0.9 | 99/100% | 2 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 32850 | 1 | 6637.1 | 162.8 | 4949.4 | 6.19 | 21.5 | 0.9 | 95/100% | 2 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 7277.4 | 166.7 | 562.8 | 6.05 | 20.7 | 0.9 | 93/100% | 1 | no-MTP | Korean context scenario (4k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 65618 | 1 | 5876.2 | 155.5 | 11166.7 | 6.48 | 21.7 | 0.9 | 98/100% | 0 | no-MTP | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 131154 | 1 | 4732.9 | 146.9 | 27711.2 | 6.86 | 24.0 | 0.9 | 98/100% | 0 | no-MTP | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 3/3 |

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
| 2026-12-19 | 0.8.7 | code_python | 1024 | 1 | 3612.4 | 95.0 | 283.5 | 10.61 | 18.2 | 18.9 | 95/100% | 0 | MTP | baseline code scenario (1k/4k/32k) |
| 2026-12-19 | 0.8.7 | code_python | 4096 | 1 | 4606.9 | 128.3 | 889.1 | 7.86 | 19.7 | 20.5 | 98/100% | 0 | MTP | baseline code scenario (1k/4k/32k) |
| 2026-12-19 | 0.8.7 | code_python | 32768 | 1 | 4233.6 | 123.8 | 7740.0 | 8.14 | 20.7 | 22.1 | 97/100% | 0 | MTP | baseline code scenario (1k/4k/32k) |
| 2026-12-19 | 0.8.7 | novel_ko | 4096 | 1 | 4534.1 | 86.3 | 903.4 | 11.68 | 19.9 | 21.1 | 76/100% | 0 | MTP | Korean context scenario (4k) |
| 2026-12-19 | 0.8.6rc2 | code_python | 1024 | 1 | 3572.9 | 107.5 | 286.6 | 9.38 | 18.2 | 19.3 | 43/87% | 0 | MTP | baseline code scenario (1k/4k/32k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-19 | 0.8.6rc2 | code_python | 4096 | 1 | 4580.5 | 123.6 | 894.2 | 8.16 | 19.7 | 20.4 | 88/100% | 0 | MTP | baseline code scenario (1k/4k/32k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-19 | 0.8.6rc2 | code_python | 32768 | 1 | 4235.6 | 112.7 | 7736.3 | 8.94 | 20.7 | 22.1 | 98/100% | 0 | MTP | baseline code scenario (1k/4k/32k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-19 | 0.8.6rc2 | novel_ko | 4096 | 1 | 4568.0 | 76.6 | 896.7 | 13.16 | 19.9 | 21.1 | 92/100% | 0 | MTP | Korean context scenario (4k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-22 | 0.8.8 | code_python | 1024 | 1 | 3592.6 | 81.0 | 285.0 | 12.45 | 18.1 | 18.9 | 92/99% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.8 full model throughput re-benchmark (accuracy deferred) |
| 2026-12-22 | 0.8.8 | code_python | 4096 | 1 | 4585.0 | 123.2 | 893.4 | 8.18 | 19.9 | 20.8 | 96/100% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.8 full model throughput re-benchmark (accuracy deferred) |
| 2026-12-22 | 0.8.8 | code_python | 32768 | 1 | 4265.2 | 115.8 | 7682.6 | 8.70 | 20.9 | 21.9 | 95/100% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.8 full model throughput re-benchmark (accuracy deferred) |
| 2026-12-22 | 0.8.8 | novel_ko | 4096 | 1 | 4567.1 | 91.4 | 896.9 | 11.02 | 20.1 | 21.4 | 94/100% | 0 | MTP | Korean context scenario (4k); oMLX 0.8.8 full model throughput re-benchmark (accuracy deferred) |
| 2026-12-22 | 0.8.8 | code_python | 65536 | 1 | 3878.3 | 109.8 | 16898.0 | 9.18 | 22.1 | 25.0 | 97/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.8 long-ctx 64k/128k |
| 2026-12-22 | 0.8.8 | code_python | 131072 | 1 | 3317.9 | 95.3 | 39504.9 | 10.57 | 24.5 | 27.6 | 97/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.8 long-ctx 64k/128k |

## `Muse-Glimmer-1.5-30B-MLX-4bit`

- quant: `4bit` · size: `17.0 GB` · ctx: `1M`

| date | version | profile | prompt | batch | PP tok/s | TG tok/s | TTFT ms | TPOT ms | peak GB | phys GB | GPU% | therm | flags | notes |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---|
| 2026-12-19 | 0.8.7 | code_python | 1024 | 1 | 1663.2 | 58.0 | 615.7 | 17.38 | 15.2 | 15.8 | 99/100% | 0 | no-MTP | baseline code scenario (1k/4k/32k); checkpoint: mlx-community 19.1GB; checkpoint: mlx-community-19.1GB |
| 2026-12-19 | 0.8.7 | code_python | 4096 | 1 | 1654.3 | 57.5 | 2475.9 | 17.54 | 15.5 | 16.1 | 59/100% | 0 | no-MTP | baseline code scenario (1k/4k/32k); checkpoint: mlx-community 19.1GB; checkpoint: mlx-community-19.1GB |
| 2026-12-19 | 0.8.7 | code_python | 32768 | 1 | 1709.9 | 54.0 | 19163.8 | 18.65 | 15.8 | 16.5 | 78/100% | 0 | no-MTP | baseline code scenario (1k/4k/32k); checkpoint: mlx-community 19.1GB; checkpoint: mlx-community-19.1GB |
| 2026-12-19 | 0.8.7 | novel_ko | 4096 | 1 | 1818.0 | 57.3 | 2253.0 | 17.59 | 15.5 | 16.1 | 100/100% | 0 | no-MTP | Korean context scenario (4k); checkpoint: mlx-community 19.1GB; checkpoint: mlx-community-19.1GB |
| 2026-12-19 | 0.8.6rc2 | code_python | 1024 | 1 | 1708.0 | 57.9 | 599.5 | 17.41 | 15.2 | 15.8 | 98/100% | 0 | no-MTP | baseline code scenario (1k/4k/32k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled); checkpoint: mlx-community 19.1GB; checkpoint: mlx-community-19.1GB |
| 2026-12-19 | 0.8.6rc2 | code_python | 4096 | 1 | 1836.6 | 57.1 | 2230.2 | 17.66 | 15.5 | 16.2 | 100/100% | 0 | no-MTP | baseline code scenario (1k/4k/32k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled); checkpoint: mlx-community 19.1GB; checkpoint: mlx-community-19.1GB |
| 2026-12-19 | 0.8.6rc2 | code_python | 32768 | 1 | 1721.0 | 54.0 | 19040.4 | 18.68 | 15.8 | 16.5 | 81/100% | 0 | no-MTP | baseline code scenario (1k/4k/32k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled); checkpoint: mlx-community 19.1GB; checkpoint: mlx-community-19.1GB |
| 2026-12-19 | 0.8.6rc2 | novel_ko | 4096 | 1 | 1817.3 | 57.2 | 2253.9 | 17.62 | 15.5 | 16.2 | 99/100% | 0 | no-MTP | Korean context scenario (4k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled); checkpoint: mlx-community 19.1GB; checkpoint: mlx-community-19.1GB |
| 2026-12-22 | 0.8.8 | code_python | 1024 | 1 | 1092.3 | 42.7 | 937.4 | 23.60 | 16.0 | 18.0 | 96/100% | 0 | no-MTP, A8 | baseline code scenario (1k/4k/32k); 0.8.8 Muse new checkpoint re-check (max_concurrent=2); checkpoint: lmstudio-community-17.0GB |
| 2026-12-22 | 0.8.8 | code_python | 4096 | 1 | 1112.7 | 42.7 | 3681.1 | 23.61 | 16.4 | 18.6 | 78/100% | 0 | no-MTP, A8 | baseline code scenario (1k/4k/32k); 0.8.8 Muse new checkpoint re-check (max_concurrent=2); checkpoint: lmstudio-community-17.0GB |
| 2026-12-22 | 0.8.8 | code_python | 32768 | 1 | 1049.7 | 40.7 | 31216.7 | 24.74 | 17.1 | 19.4 | 99/100% | 0 | no-MTP, A8 | baseline code scenario (1k/4k/32k); 0.8.8 Muse new checkpoint re-check (max_concurrent=2); checkpoint: lmstudio-community-17.0GB |
| 2026-12-22 | 0.8.8 | novel_ko | 4096 | 1 | 1106.3 | 42.6 | 3702.5 | 23.64 | 16.4 | 18.7 | 99/100% | 0 | no-MTP, A8 | Korean context scenario (4k); 0.8.8 Muse new checkpoint re-check (max_concurrent=2); checkpoint: lmstudio-community-17.0GB |
| 2026-12-22 | 0.8.8 | code_python | 65536 | 1 | 979.0 | 38.6 | 66940.8 | 26.09 | 18.0 | 20.4 | 98/100% | 0 | no-MTP, A8 | long-context sweep (64k/128k); oMLX 0.8.8 long-ctx 64k/128k; checkpoint: lmstudio-community-17.0GB |
| 2026-12-22 | 0.8.8 | code_python | 131072 | 1 | 866.8 | 35.3 | 151205.2 | 28.52 | 19.6 | 22.0 | 94/100% | 1 | no-MTP, A8 | long-context sweep (64k/128k); oMLX 0.8.8 long-ctx 64k/128k; checkpoint: lmstudio-community-17.0GB |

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
| 2026-12-19 | 0.8.7 | code_python | 1024 | 1 | 3536.1 | 122.9 | 289.6 | 8.20 | 56.5 | 57.6 | 91/97% | 0 | MTP | baseline code scenario (1k/4k/32k) |
| 2026-12-19 | 0.8.7 | code_python | 4096 | 1 | 4571.1 | 133.2 | 896.1 | 7.57 | 57.8 | 58.5 | 95/99% | 0 | MTP | baseline code scenario (1k/4k/32k) |
| 2026-12-19 | 0.8.7 | code_python | 32768 | 1 | 4623.8 | 144.2 | 7086.8 | 6.99 | 57.9 | 59.5 | 96/100% | 0 | MTP | baseline code scenario (1k/4k/32k) |
| 2026-12-19 | 0.8.7 | novel_ko | 4096 | 1 | 4640.1 | 111.4 | 882.7 | 9.05 | 57.9 | 58.7 | 92/100% | 0 | MTP | Korean context scenario (4k) |
| 2026-12-22 | 0.8.8 | code_python | 1024 | 1 | 3177.8 | 141.3 | 322.2 | 7.13 | 56.9 | 58.0 | 85/91% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.8 full model throughput re-benchmark (accuracy deferred) |
| 2026-12-22 | 0.8.8 | code_python | 4096 | 1 | 4368.5 | 143.6 | 937.6 | 7.02 | 58.2 | 59.2 | 93/100% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.8 full model throughput re-benchmark (accuracy deferred) |
| 2026-12-22 | 0.8.8 | code_python | 32768 | 1 | 4558.8 | 131.2 | 7187.8 | 7.68 | 58.4 | 59.9 | 66/100% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.8 full model throughput re-benchmark (accuracy deferred) |
| 2026-12-22 | 0.8.8 | novel_ko | 4096 | 1 | 4577.4 | 175.8 | 894.8 | 5.73 | 58.3 | 60.1 | 90/100% | 0 | MTP | Korean context scenario (4k); 0.8.8 outlier re-check (max_concurrent=2) |
| 2026-12-22 | 0.8.8 | code_python | 65536 | 1 | 4559.9 | 166.3 | 14372.3 | 6.06 | 58.8 | 61.7 | 97/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.8 long-ctx 64k/128k |
| 2026-12-22 | 0.8.8 | code_python | 131072 | 1 | 4366.9 | 221.8 | 30015.2 | 4.54 | 59.5 | 62.9 | 95/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.8 long-ctx 64k/128k |
| 2026-12-23 | 0.8.9 | code_python | 65536 | 1 | 4577.7 | 187.4 | 14316.4 | 5.38 | 58.8 | 60.4 | 94/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.9 full model throughput re-benchmark (accuracy deferred) |
| 2026-12-23 | 0.8.9 | code_python | 131072 | 1 | 4375.0 | 217.9 | 29959.6 | 4.63 | 59.5 | 61.6 | 96/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.9 full model throughput re-benchmark (accuracy deferred) |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 3591.5 | 137.7 | 285.1 | 7.32 | 56.9 | 56.9 | 56/64% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 clean quick bench |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 3843.7 | 135.4 | 1065.6 | 7.44 | 58.2 | 58.7 | 91/97% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 clean quick bench |
| 2026-12-23 | 0.8.9 | code_python | 32768 | 1 | 4551.9 | 149.7 | 7198.7 | 6.73 | 58.4 | 59.7 | 97/100% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 clean quick bench |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 4624.7 | 167.9 | 885.7 | 6.00 | 58.2 | 59.4 | 88/100% | 0 | MTP | Korean context scenario (4k); oMLX 0.8.9 outlier remeasure |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 3595.9 | 124.2 | 284.8 | 8.12 | 56.9 | 57.0 | 84/97% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 4587.5 | 144.1 | 892.9 | 7.00 | 58.2 | 59.5 | 95/100% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 32768 | 1 | 4643.6 | 151.8 | 7056.6 | 6.64 | 58.4 | 60.3 | 97/100% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 4537.6 | 138.5 | 902.7 | 7.27 | 58.3 | 59.6 | 85/100% | 0 | MTP | Korean context scenario (4k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 65536 | 1 | 4566.2 | 173.8 | 14352.4 | 5.80 | 58.8 | 60.7 | 97/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 131072 | 1 | 4380.0 | 211.1 | 29925.0 | 4.77 | 59.5 | 61.9 | 96/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 3546.6 | 148.1 | 288.7 | 6.80 | 56.9 | 57.6 | 86/97% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 4603.8 | 134.2 | 889.7 | 7.51 | 58.2 | 59.3 | 96/100% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 32768 | 1 | 4632.7 | 153.8 | 7073.2 | 6.55 | 58.4 | 60.2 | 92/100% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 4635.4 | 144.1 | 883.6 | 6.99 | 58.3 | 59.9 | 92/100% | 0 | MTP | Korean context scenario (4k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 65536 | 1 | 4567.4 | 172.2 | 14348.5 | 5.85 | 58.8 | 60.8 | 95/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 131072 | 1 | 4386.5 | 236.2 | 29880.7 | 4.27 | 59.5 | 61.9 | 96/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 3/3 |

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
| 2026-12-19 | 0.8.7 | code_python | 1024 | 1 | 6311.7 | 275.6 | 162.2 | 3.66 | 37.4 | 37.6 | 62/63% | 0 | MTP | baseline code scenario (1k/4k/32k) |
| 2026-12-19 | 0.8.7 | code_python | 4096 | 1 | 9179.0 | 231.3 | 446.2 | 4.36 | 38.0 | 39.2 | 72/97% | 0 | MTP | baseline code scenario (1k/4k/32k) |
| 2026-12-19 | 0.8.7 | code_python | 32768 | 1 | 6833.0 | 322.6 | 4795.6 | 3.12 | 38.6 | 39.8 | 90/100% | 0 | MTP | baseline code scenario (1k/4k/32k) |
| 2026-12-19 | 0.8.7 | novel_ko | 4096 | 1 | 9125.0 | 203.0 | 448.9 | 4.96 | 38.1 | 38.5 | 76/91% | 0 | MTP | Korean context scenario (4k) |
| 2026-12-19 | 0.8.7 | code_python | 1024 | 1 | 6659.5 | 256.1 | 153.8 | 3.94 | 37.4 | 37.8 | 60/69% | 0 | MTP | baseline code scenario (1k/4k/32k); repro check: 1k prefill 0.8.7 |
| 2026-12-19 | 0.8.7 | code_python | 4096 | 1 | 9362.9 | 210.8 | 437.5 | 4.78 | 38.0 | 39.3 | 70/97% | 0 | MTP | baseline code scenario (1k/4k/32k); repro check: 1k prefill 0.8.7 |
| 2026-12-19 | 0.8.7 | code_python | 32768 | 1 | 6846.9 | 330.7 | 4785.8 | 3.05 | 38.6 | 40.0 | 94/100% | 0 | MTP | baseline code scenario (1k/4k/32k); repro check: 1k prefill 0.8.7 |
| 2026-12-19 | 0.8.6rc2 | code_python | 1024 | 1 | 6514.2 | 271.4 | 157.2 | 3.71 | 37.4 | 37.5 | 60/79% | 0 | MTP | baseline code scenario (1k/4k/32k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-19 | 0.8.6rc2 | code_python | 4096 | 1 | 9372.4 | 242.4 | 437.0 | 4.16 | 38.0 | 39.1 | 67/97% | 0 | MTP | baseline code scenario (1k/4k/32k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-19 | 0.8.6rc2 | code_python | 32768 | 1 | 6836.6 | 306.3 | 4793.0 | 3.29 | 38.6 | 39.8 | 90/100% | 0 | MTP | baseline code scenario (1k/4k/32k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-19 | 0.8.6rc2 | novel_ko | 4096 | 1 | 8997.5 | 167.7 | 455.2 | 6.01 | 38.1 | 38.4 | 66/91% | 0 | MTP | Korean context scenario (4k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-22 | 0.8.8 | code_python | 1024 | 1 | 6684.5 | 254.2 | 153.2 | 3.97 | 37.4 | 38.2 | 48/67% | 0 | MTP | baseline code scenario (1k/4k/32k); 0.8.8 outlier re-check (max_concurrent=2) |
| 2026-12-22 | 0.8.8 | code_python | 4096 | 1 | 9326.1 | 226.9 | 439.2 | 4.44 | 38.0 | 39.0 | 77/95% | 0 | MTP | baseline code scenario (1k/4k/32k); 0.8.8 outlier re-check (max_concurrent=2) |
| 2026-12-22 | 0.8.8 | code_python | 32768 | 1 | 6819.2 | 324.9 | 4805.2 | 3.10 | 38.6 | 40.4 | 92/100% | 0 | MTP | baseline code scenario (1k/4k/32k); 0.8.8 outlier re-check (max_concurrent=2) |
| 2026-12-22 | 0.8.8 | novel_ko | 4096 | 1 | 9349.8 | 203.3 | 438.1 | 4.96 | 38.1 | 39.1 | 62/92% | 0 | MTP | Korean context scenario (4k); 0.8.8 outlier re-check (max_concurrent=2) |
| 2026-12-22 | 0.8.8 | code_python | 65536 | 1 | 5344.8 | 195.0 | 12261.6 | 5.17 | 39.4 | 42.0 | 97/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.8 long-ctx 64k/128k |
| 2026-12-22 | 0.8.8 | code_python | 131072 | 1 | 3690.6 | 161.3 | 35514.9 | 6.25 | 40.8 | 43.6 | 98/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.8 long-ctx 64k/128k |
| 2026-12-23 | 0.8.9 | code_python | 65536 | 1 | 5444.8 | 206.6 | 12036.4 | 4.88 | 39.4 | 40.6 | 97/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.9 full model throughput re-benchmark (accuracy deferred) |
| 2026-12-23 | 0.8.9 | code_python | 131072 | 1 | 3676.9 | 184.8 | 35647.5 | 5.45 | 40.8 | 42.3 | 99/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.9 full model throughput re-benchmark (accuracy deferred) |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 9227.3 | 221.0 | 443.9 | 4.56 | 38.1 | 38.5 | 66/93% | 0 | MTP | Korean context scenario (4k); oMLX 0.8.9 clean quick bench |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 6681.9 | 266.3 | 153.2 | 3.78 | 37.4 | 37.7 | 78/98% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 outlier remeasure |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 9385.3 | 227.4 | 436.4 | 4.43 | 38.0 | 39.3 | 64/97% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 outlier remeasure |
| 2026-12-23 | 0.8.9 | code_python | 32768 | 1 | 6829.3 | 335.8 | 4798.1 | 3.00 | 38.6 | 39.9 | 94/100% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 outlier remeasure |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 6727.2 | 262.7 | 152.2 | 3.84 | 37.4 | 37.9 | 40/43% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 9342.4 | 220.7 | 438.4 | 4.57 | 38.0 | 39.5 | 42/72% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 32768 | 1 | 6825.5 | 333.5 | 4800.8 | 3.02 | 38.6 | 40.1 | 95/100% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 9095.1 | 239.8 | 450.4 | 4.20 | 38.1 | 38.8 | 38/72% | 0 | MTP | Korean context scenario (4k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 65536 | 1 | 5386.7 | 164.4 | 12166.3 | 6.13 | 39.4 | 40.9 | 97/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 131072 | 1 | 3666.2 | 190.3 | 35751.8 | 5.30 | 40.8 | 42.6 | 99/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 6578.8 | 267.2 | 155.7 | 3.77 | 37.4 | 38.0 | 56/59% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 9382.8 | 232.7 | 436.5 | 4.33 | 38.0 | 39.6 | 47/68% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 32768 | 1 | 6834.8 | 321.2 | 4794.3 | 3.14 | 38.6 | 40.2 | 90/100% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 9154.6 | 165.7 | 447.4 | 6.08 | 38.1 | 39.0 | 75/93% | 0 | MTP | Korean context scenario (4k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 65536 | 1 | 5343.0 | 205.1 | 12265.7 | 4.91 | 39.4 | 41.2 | 93/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 131072 | 1 | 3685.8 | 173.8 | 35561.6 | 5.80 | 40.8 | 42.7 | 99/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 3/3 |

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
| 2026-12-19 | 0.8.7 | code_python | 1024 | 1 | 1856.3 | 83.3 | 551.6 | 12.09 | 30.2 | 31.2 | 90/100% | 0 | MTP, A8 | baseline code scenario (1k/4k/32k) |
| 2026-12-19 | 0.8.7 | code_python | 4096 | 1 | 1985.3 | 78.9 | 2063.1 | 12.77 | 31.3 | 32.5 | 96/100% | 0 | MTP, A8 | baseline code scenario (1k/4k/32k) |
| 2026-12-19 | 0.8.7 | code_python | 32768 | 1 | 1698.6 | 138.7 | 19291.5 | 7.27 | 33.2 | 34.6 | 99/100% | 0 | MTP, A8 | baseline code scenario (1k/4k/32k) |
| 2026-12-19 | 0.8.7 | novel_ko | 4096 | 1 | 1957.7 | 57.0 | 2092.2 | 17.67 | 31.5 | 32.6 | 94/100% | 0 | MTP, A8 | Korean context scenario (4k) |
| 2026-12-19 | 0.8.6rc2 | code_python | 1024 | 1 | 1865.2 | 71.2 | 549.0 | 14.15 | 30.2 | 31.2 | 82/100% | 0 | MTP, A8 | baseline code scenario (1k/4k/32k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-19 | 0.8.6rc2 | code_python | 4096 | 1 | 1982.7 | 72.6 | 2065.9 | 13.89 | 31.3 | 32.4 | 94/100% | 0 | MTP, A8 | baseline code scenario (1k/4k/32k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-19 | 0.8.6rc2 | code_python | 32768 | 1 | 1700.5 | 133.6 | 19269.1 | 7.55 | 33.2 | 34.7 | 99/100% | 0 | MTP, A8 | baseline code scenario (1k/4k/32k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-19 | 0.8.6rc2 | novel_ko | 4096 | 1 | 1960.4 | 56.6 | 2089.3 | 17.80 | 31.5 | 32.5 | 95/100% | 0 | MTP, A8 | Korean context scenario (4k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-22 | 0.8.8 | code_python | 1024 | 1 | 1856.9 | 86.2 | 551.5 | 11.70 | 30.2 | 31.4 | 87/100% | 0 | MTP, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.8 full model throughput re-benchmark (accuracy deferred) |
| 2026-12-22 | 0.8.8 | code_python | 4096 | 1 | 1979.2 | 72.6 | 2069.6 | 13.88 | 31.3 | 32.5 | 95/100% | 0 | MTP, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.8 full model throughput re-benchmark (accuracy deferred) |
| 2026-12-22 | 0.8.8 | code_python | 32768 | 1 | 1700.9 | 151.3 | 19264.9 | 6.66 | 33.2 | 34.8 | 98/100% | 0 | MTP, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.8 full model throughput re-benchmark (accuracy deferred) |
| 2026-12-22 | 0.8.8 | novel_ko | 4096 | 1 | 1962.7 | 55.9 | 2086.9 | 18.03 | 31.5 | 32.6 | 94/100% | 0 | MTP, A8 | Korean context scenario (4k); oMLX 0.8.8 full model throughput re-benchmark (accuracy deferred) |
| 2026-12-22 | 0.8.8 | code_python | 65536 | 1 | 1424.8 | 69.4 | 45995.3 | 14.52 | 35.6 | 38.3 | 99/100% | 0 | MTP, A8 | long-context sweep (64k/128k); oMLX 0.8.8 long-ctx 64k/128k |
| 2026-12-22 | 0.8.8 | code_python | 131072 | 1 | 1073.0 | 69.4 | 122156.2 | 14.52 | 40.2 | 42.4 | 99/100% | 0 | MTP, A8 | long-context sweep (64k/128k); oMLX 0.8.8 long-ctx 64k/128k |
| 2026-12-23 | 0.8.9 | code_python | 65536 | 1 | 1428.5 | 67.8 | 45877.8 | 14.87 | 35.6 | 37.3 | 99/100% | 0 | MTP, A8 | long-context sweep (64k/128k); oMLX 0.8.9 full model throughput re-benchmark (accuracy deferred) |
| 2026-12-23 | 0.8.9 | code_python | 131072 | 1 | 1076.3 | 68.9 | 121785.1 | 14.63 | 40.2 | 41.4 | 99/100% | 0 | MTP, A8 | long-context sweep (64k/128k); oMLX 0.8.9 full model throughput re-benchmark (accuracy deferred) |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 1724.7 | 85.6 | 593.7 | 11.78 | 30.2 | 31.5 | 92/100% | 0 | MTP, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 clean quick bench |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 1989.2 | 64.7 | 2059.1 | 15.57 | 31.3 | 32.4 | 96/100% | 0 | MTP, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 clean quick bench |
| 2026-12-23 | 0.8.9 | code_python | 32768 | 1 | 1701.4 | 151.5 | 19259.5 | 6.65 | 33.2 | 34.7 | 99/100% | 0 | MTP, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 clean quick bench |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 1962.5 | 56.7 | 2087.1 | 17.77 | 31.5 | 32.6 | 96/100% | 0 | MTP, A8 | Korean context scenario (4k); oMLX 0.8.9 clean quick bench |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 1862.1 | 86.3 | 549.9 | 11.68 | 30.2 | 31.4 | 92/100% | 0 | MTP, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 1985.4 | 74.6 | 2063.1 | 13.51 | 31.3 | 32.9 | 95/100% | 0 | MTP, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 32768 | 1 | 1699.9 | 155.9 | 19276.6 | 6.47 | 33.2 | 35.0 | 99/100% | 0 | MTP, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 1955.9 | 62.6 | 2094.2 | 16.11 | 31.5 | 32.9 | 93/100% | 0 | MTP, A8 | Korean context scenario (4k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 65536 | 1 | 1425.7 | 69.4 | 45967.3 | 14.53 | 35.6 | 37.3 | 99/100% | 0 | MTP, A8 | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 131072 | 1 | 1073.3 | 70.1 | 122119.8 | 14.37 | 40.2 | 41.8 | 99/100% | 2 | MTP, A8 | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 1853.4 | 76.3 | 552.5 | 13.21 | 30.2 | 31.6 | 86/100% | 0 | MTP, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 1988.5 | 73.5 | 2059.8 | 13.72 | 31.3 | 33.1 | 96/100% | 0 | MTP, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 32768 | 1 | 1700.7 | 154.8 | 19267.5 | 6.51 | 33.2 | 35.1 | 98/100% | 0 | MTP, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 1962.3 | 63.7 | 2087.4 | 15.83 | 31.5 | 33.0 | 91/100% | 0 | MTP, A8 | Korean context scenario (4k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 65536 | 1 | 1425.6 | 69.7 | 45969.9 | 14.46 | 35.6 | 37.4 | 98/100% | 0 | MTP, A8 | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 131072 | 1 | 1073.6 | 64.8 | 122085.6 | 15.55 | 40.2 | 41.9 | 99/100% | 2 | MTP, A8 | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 3/3 |

## `Qwen3.8-Flash-Next-UD-IQ4_XS`

- quant: `Q4_XS` · size: `88.1 GB` · ctx: `256k`

| date | version | profile | prompt | batch | PP tok/s | TG tok/s | TTFT ms | TPOT ms | peak GB | phys GB | GPU% | therm | flags | notes |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---|
| 2026-12-23 | 0.8.9 | code_python | 131128 | 1 | 4820.3 | 146.3 | 27203.3 | 6.89 | 65.9 | 0.5 | 95/100% | 0 | no-MTP | Qwen3.8 Flash-Next Splash UD-IQ4_XS long-context test; Qwen3.8 Flash-Next Splash UD-IQ4_XS 128k/200k context check |
| 2026-12-23 | 0.8.9 | code_python | 200073 | 1 | 4795.2 | 162.4 | 41723.9 | 6.20 | 67.8 | 0.6 | 97/100% | 0 | no-MTP | Qwen3.8 Flash-Next Splash UD-IQ4_XS long-context test; Qwen3.8 Flash-Next Splash UD-IQ4_XS 128k/200k context check |
| 2026-12-23 | 0.8.9 | code_python | 65592 | 1 | 4887.3 | 145.3 | 13421.0 | 6.94 | 65.1 | 1.1 | 93/100% | 0 | no-MTP | long-context 64k fill-in; oMLX 0.8.9 fill-in quick bench |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 3875.4 | 211.9 | 264.2 | 4.76 | 64.3 | 0.5 | 28/80% | 0 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 clean quick bench |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 4730.4 | 197.9 | 865.9 | 5.09 | 64.3 | 0.5 | 47/100% | 0 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 clean quick bench |
| 2026-12-23 | 0.8.9 | code_python | 32822 | 1 | 5027.8 | 219.2 | 6528.1 | 4.60 | 64.8 | 0.6 | 88/100% | 0 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 clean quick bench |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 4372.6 | 102.1 | 936.7 | 9.87 | 64.2 | 0.5 | 43/100% | 0 | no-MTP | Korean context scenario (4k); oMLX 0.8.9 clean quick bench |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 3774.8 | 209.0 | 271.3 | 4.82 | 64.3 | 0.8 | 18/45% | 1 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 4720.3 | 193.5 | 867.7 | 5.21 | 64.3 | 1.0 | 47/100% | 1 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 32821 | 1 | 5026.8 | 214.9 | 6529.1 | 4.69 | 64.9 | 1.0 | 87/100% | 1 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 4365.0 | 114.9 | 938.4 | 8.77 | 64.2 | 0.8 | 40/100% | 0 | no-MTP | Korean context scenario (4k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 65592 | 1 | 4871.5 | 283.7 | 13464.6 | 3.55 | 65.1 | 0.8 | 95/100% | 0 | no-MTP | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 131128 | 1 | 4870.1 | 158.3 | 26925.4 | 6.37 | 66.9 | 0.9 | 94/100% | 0 | no-MTP | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 3741.9 | 210.0 | 273.7 | 4.80 | 64.3 | 1.0 | 16/39% | 1 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 4690.9 | 199.7 | 873.2 | 5.05 | 64.4 | 1.0 | 48/100% | 1 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 32820 | 1 | 5012.8 | 264.6 | 6547.3 | 3.81 | 64.9 | 1.1 | 91/100% | 1 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 4328.5 | 105.9 | 946.3 | 9.52 | 64.3 | 1.0 | 44/100% | 1 | no-MTP | Korean context scenario (4k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 65592 | 1 | 4869.0 | 161.2 | 13471.2 | 6.25 | 65.1 | 1.0 | 93/100% | 0 | no-MTP | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 131128 | 1 | 4870.6 | 160.1 | 26922.6 | 6.30 | 66.9 | 1.2 | 95/100% | 0 | no-MTP | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 3/3 |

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
| 2026-12-19 | 0.8.7 | code_python | 1024 | 1 | 1999.6 | 162.8 | 512.1 | 6.19 | 71.9 | 72.3 | 79/95% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k) |
| 2026-12-19 | 0.8.7 | code_python | 4096 | 1 | 3373.0 | 126.7 | 1214.3 | 7.96 | 72.3 | 73.7 | 78/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k) |
| 2026-12-19 | 0.8.7 | code_python | 32768 | 1 | 5117.9 | 139.1 | 6402.6 | 7.25 | 74.7 | 77.4 | 94/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k) |
| 2026-12-19 | 0.8.7 | novel_ko | 4096 | 1 | 2830.2 | 105.7 | 1447.3 | 9.53 | 72.4 | 73.8 | 72/100% | 0 | MTP, PLE-SSD, A8 | Korean context scenario (4k) |
| 2026-12-19 | 0.8.6rc2 | code_python | 1024 | 1 | 2011.3 | 141.5 | 509.1 | 7.12 | 71.9 | 72.3 | 82/95% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-19 | 0.8.6rc2 | code_python | 4096 | 1 | 3392.5 | 136.8 | 1207.4 | 7.37 | 72.3 | 73.7 | 88/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-19 | 0.8.6rc2 | code_python | 32768 | 1 | 5129.9 | 138.1 | 6387.6 | 7.30 | 74.7 | 77.3 | 93/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-19 | 0.8.6rc2 | novel_ko | 4096 | 1 | 2765.1 | 102.1 | 1481.3 | 9.87 | 72.1 | 73.6 | 75/100% | 0 | MTP, PLE-SSD, A8 | Korean context scenario (4k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-22 | 0.8.8 | code_python | 1024 | 1 | 1749.2 | 134.7 | 585.4 | 7.48 | 71.9 | 73.5 | 80/95% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); 0.8.8 outlier re-check (max_concurrent=2) |
| 2026-12-22 | 0.8.8 | code_python | 4096 | 1 | 2903.6 | 159.4 | 1410.7 | 6.32 | 72.1 | 74.1 | 81/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); 0.8.8 outlier re-check (max_concurrent=2) |
| 2026-12-22 | 0.8.8 | code_python | 32768 | 1 | 5017.8 | 135.2 | 6530.4 | 7.45 | 74.5 | 77.7 | 86/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); 0.8.8 outlier re-check (max_concurrent=2) |
| 2026-12-22 | 0.8.8 | novel_ko | 4096 | 1 | 2422.4 | 110.2 | 1690.9 | 9.15 | 72.2 | 74.2 | 62/100% | 0 | MTP, PLE-SSD, A8 | Korean context scenario (4k); 0.8.8 outlier re-check (max_concurrent=2) |
| 2026-12-22 | 0.8.8 | code_python | 65536 | 1 | 4908.9 | 130.3 | 13350.3 | 7.74 | 75.6 | 78.6 | 91/100% | 0 | MTP, PLE-SSD, A8 | long-context sweep (64k/128k); 0.8.8 post-restart long-ctx verification |
| 2026-12-22 | 0.8.8 | code_python | 131072 | 1 | 5163.7 | 101.6 | 25383.1 | 9.92 | 77.5 | 80.8 | 95/100% | 0 | MTP, PLE-SSD, A8 | long-context sweep (64k/128k); 0.8.8 post-restart long-ctx verification |
| 2026-12-23 | 0.8.9 | code_python | 65536 | 1 | 5046.1 | 128.5 | 12987.4 | 7.84 | 75.9 | 79.0 | 93/100% | 0 | MTP, PLE-SSD, A8 | long-context sweep (64k/128k); oMLX 0.8.9 full model throughput re-benchmark (accuracy deferred) |
| 2026-12-23 | 0.8.9 | code_python | 131072 | 1 | 5178.9 | 106.3 | 25309.0 | 9.48 | 77.7 | 81.1 | 91/100% | 0 | MTP, PLE-SSD, A8 | long-context sweep (64k/128k); oMLX 0.8.9 full model throughput re-benchmark (accuracy deferred) |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 2571.4 | 107.7 | 1592.9 | 9.36 | 72.5 | 73.9 | 73/100% | 0 | MTP, PLE-SSD, A8 | Korean context scenario (4k); oMLX 0.8.9 clean quick bench |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 1756.8 | 139.4 | 582.9 | 7.23 | 72.1 | 73.2 | 87/96% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 outlier remeasure |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 2974.3 | 143.5 | 1377.1 | 7.03 | 72.1 | 73.7 | 80/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 outlier remeasure |
| 2026-12-23 | 0.8.9 | code_python | 32768 | 1 | 4972.7 | 137.9 | 6589.6 | 7.31 | 74.7 | 77.2 | 76/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 outlier remeasure |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 1749.7 | 164.6 | 585.3 | 6.12 | 72.1 | 73.4 | 78/95% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 2938.6 | 141.0 | 1393.8 | 7.15 | 72.1 | 73.9 | 89/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 32768 | 1 | 5022.5 | 145.1 | 6524.3 | 6.94 | 74.7 | 77.5 | 91/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 2452.0 | 94.1 | 1670.5 | 10.71 | 72.5 | 74.2 | 74/100% | 0 | MTP, PLE-SSD, A8 | Korean context scenario (4k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 65536 | 1 | 5074.7 | 109.5 | 12914.4 | 9.20 | 76.0 | 79.0 | 82/100% | 0 | MTP, PLE-SSD, A8 | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 131072 | 1 | 5154.5 | 95.6 | 25428.5 | 10.54 | 77.7 | 81.2 | 85/100% | 0 | MTP, PLE-SSD, A8 | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 1745.9 | 139.4 | 586.5 | 7.23 | 72.1 | 73.6 | 74/95% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 3127.1 | 132.0 | 1309.8 | 7.63 | 72.1 | 74.0 | 79/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 32768 | 1 | 4970.4 | 143.9 | 6592.7 | 7.00 | 74.7 | 77.8 | 90/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 2519.3 | 133.6 | 1625.9 | 7.54 | 72.4 | 74.4 | 70/100% | 0 | MTP, PLE-SSD, A8 | Korean context scenario (4k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 65536 | 1 | 5054.3 | 123.9 | 12966.3 | 8.14 | 76.0 | 79.2 | 92/100% | 0 | MTP, PLE-SSD, A8 | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 131072 | 1 | 5182.4 | 99.7 | 25291.7 | 10.10 | 77.7 | 81.4 | 95/100% | 0 | MTP, PLE-SSD, A8 | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 3/3 |

## `Qwen3.8-Flash-Next-oQ4h-mtp`

- quant: `oQ4h-mtp` · size: `105.2 GB` · ctx: `192k`

| date | version | profile | prompt | batch | PP tok/s | TG tok/s | TTFT ms | TPOT ms | peak GB | phys GB | GPU% | therm | flags | notes |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---|
| 2026-12-18 | 0.8.6 | code_python | 1024 | 1 | 1955.2 | 130.8 | 523.7 | 7.70 | 72.9 | 74.8 | 85/100% | 0 | MTP, PLE-SSD | baseline code scenario (1k/4k/32k); oMLX 0.8.6 Flash-Next oQ4e vs oQ4h comparison (clean rerun) |
| 2026-12-18 | 0.8.6 | code_python | 4096 | 1 | 3131.9 | 116.1 | 1307.8 | 8.68 | 73.1 | 75.9 | 90/100% | 0 | MTP, PLE-SSD | baseline code scenario (1k/4k/32k); oMLX 0.8.6 Flash-Next oQ4e vs oQ4h comparison (clean rerun) |
| 2026-12-18 | 0.8.6 | code_python | 32768 | 1 | 4166.2 | 125.5 | 7865.3 | 8.03 | 75.7 | 79.6 | 98/100% | 0 | MTP, PLE-SSD | baseline code scenario (1k/4k/32k); oMLX 0.8.6 Flash-Next oQ4e vs oQ4h comparison (clean rerun) |
| 2026-12-18 | 0.8.6 | novel_ko | 4096 | 1 | 2694.5 | 87.7 | 1520.1 | 11.50 | 73.2 | 76.0 | 86/100% | 0 | MTP, PLE-SSD | Korean context scenario (4k); oMLX 0.8.6 Flash-Next oQ4e vs oQ4h comparison (clean rerun) |
| 2026-12-18 | 0.8.6 | code_python | 65536 | 1 | 4171.1 | 113.9 | 15711.8 | 8.85 | 76.8 | 80.9 | 97/100% | 0 | MTP, PLE-SSD | long-context 64k only (128k blocked by prefill memory guard on oQ4h); Flash-Next oQ4h long-ctx 64k (128k exceeds prefill guard) |
| 2026-12-19 | 0.8.7 | code_python | 1024 | 1 | 1819.6 | 128.1 | 562.7 | 7.87 | 72.9 | 74.1 | 72/97% | 0 | MTP, PLE-SSD | baseline code scenario (1k/4k/32k) |
| 2026-12-19 | 0.8.7 | code_python | 4096 | 1 | 3083.7 | 114.7 | 1328.3 | 8.79 | 73.1 | 74.8 | 82/100% | 0 | MTP, PLE-SSD | baseline code scenario (1k/4k/32k) |
| 2026-12-19 | 0.8.7 | code_python | 32768 | 1 | 4147.1 | 122.7 | 7901.4 | 8.22 | 75.7 | 78.6 | 95/100% | 0 | MTP, PLE-SSD | baseline code scenario (1k/4k/32k) |
| 2026-12-19 | 0.8.7 | novel_ko | 4096 | 1 | 2598.1 | 120.7 | 1576.5 | 8.35 | 73.2 | 74.9 | 82/100% | 0 | MTP, PLE-SSD | Korean context scenario (4k) |
| 2026-12-19 | 0.8.6rc2 | code_python | 1024 | 1 | 860.4 | 134.3 | 1190.2 | 7.50 | 72.9 | 73.9 | 75/93% | 0 | MTP, PLE-SSD | baseline code scenario (1k/4k/32k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-19 | 0.8.6rc2 | code_python | 4096 | 1 | 3066.6 | 118.6 | 1335.7 | 8.50 | 73.1 | 74.8 | 91/100% | 0 | MTP, PLE-SSD | baseline code scenario (1k/4k/32k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-19 | 0.8.6rc2 | code_python | 32768 | 1 | 3743.7 | 117.8 | 8752.8 | 8.56 | 75.7 | 78.4 | 92/100% | 0 | MTP, PLE-SSD | baseline code scenario (1k/4k/32k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-19 | 0.8.6rc2 | novel_ko | 4096 | 1 | 2566.3 | 129.0 | 1596.1 | 7.82 | 73.2 | 75.0 | 79/100% | 0 | MTP, PLE-SSD | Korean context scenario (4k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |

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
| 2026-12-19 | 0.8.7 | code_python | 1024 | 1 | 2858.8 | 194.2 | 358.2 | 5.19 | 37.6 | 38.4 | 65/75% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k) |
| 2026-12-19 | 0.8.7 | code_python | 4096 | 1 | 5203.6 | 172.4 | 787.1 | 5.85 | 37.9 | 38.6 | 81/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k) |
| 2026-12-19 | 0.8.7 | code_python | 32768 | 1 | 8474.2 | 230.7 | 3866.8 | 4.37 | 39.7 | 41.2 | 92/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k) |
| 2026-12-19 | 0.8.7 | novel_ko | 4096 | 1 | 4688.8 | 125.1 | 873.6 | 8.06 | 37.9 | 39.2 | 66/96% | 0 | MTP, PLE-SSD, A8 | Korean context scenario (4k) |
| 2026-12-19 | 0.8.6rc2 | code_python | 1024 | 1 | 2848.0 | 177.1 | 359.5 | 5.69 | 37.6 | 38.5 | 66/81% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-19 | 0.8.6rc2 | code_python | 4096 | 1 | 5148.5 | 188.2 | 795.6 | 5.35 | 37.9 | 39.0 | 80/96% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-19 | 0.8.6rc2 | code_python | 32768 | 1 | 8444.6 | 239.1 | 3880.3 | 4.22 | 39.7 | 41.3 | 89/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-19 | 0.8.6rc2 | novel_ko | 4096 | 1 | 4632.0 | 171.2 | 884.3 | 5.89 | 37.9 | 39.2 | 74/96% | 0 | MTP, PLE-SSD, A8 | Korean context scenario (4k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-22 | 0.8.8 | code_python | 1024 | 1 | 2453.3 | 190.5 | 417.4 | 5.29 | 37.6 | 38.4 | 67/82% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); 0.8.8 outlier re-check (max_concurrent=2) |
| 2026-12-22 | 0.8.8 | code_python | 4096 | 1 | 4425.0 | 169.9 | 925.6 | 5.93 | 37.7 | 39.4 | 81/96% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); 0.8.8 outlier re-check (max_concurrent=2) |
| 2026-12-22 | 0.8.8 | code_python | 32768 | 1 | 8222.1 | 227.9 | 3985.4 | 4.42 | 39.5 | 41.9 | 88/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); 0.8.8 outlier re-check (max_concurrent=2) |
| 2026-12-22 | 0.8.8 | novel_ko | 4096 | 1 | 3433.0 | 147.1 | 1193.1 | 6.85 | 37.8 | 40.1 | 61/96% | 0 | MTP, PLE-SSD, A8 | Korean context scenario (4k); 0.8.8 Qwen4 novel_ko re-check (max_concurrent=2) |
| 2026-12-22 | 0.8.8 | code_python | 65536 | 1 | 8343.2 | 184.4 | 7855.0 | 5.47 | 40.4 | 43.7 | 88/100% | 0 | MTP, PLE-SSD, A8 | long-context sweep (64k/128k); oMLX 0.8.8 long-ctx 64k/128k |
| 2026-12-22 | 0.8.8 | code_python | 131072 | 1 | 9381.7 | 153.6 | 13971.1 | 6.56 | 42.1 | 45.9 | 96/100% | 0 | MTP, PLE-SSD, A8 | long-context sweep (64k/128k); oMLX 0.8.8 long-ctx 64k/128k |
| 2026-12-23 | 0.8.9 | code_python | 65536 | 1 | 8751.3 | 182.1 | 7488.7 | 5.54 | 40.7 | 42.5 | 91/100% | 0 | MTP, PLE-SSD, A8 | long-context sweep (64k/128k); oMLX 0.8.9 full model throughput re-benchmark (accuracy deferred) |
| 2026-12-23 | 0.8.9 | code_python | 131072 | 1 | 9044.5 | 155.1 | 14491.9 | 6.50 | 42.3 | 44.6 | 96/100% | 0 | MTP, PLE-SSD, A8 | long-context sweep (64k/128k); oMLX 0.8.9 full model throughput re-benchmark (accuracy deferred) |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 2232.6 | 197.9 | 458.7 | 5.09 | 37.8 | 38.1 | 80/96% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 outlier remeasure |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 4440.1 | 168.2 | 922.5 | 5.99 | 37.7 | 38.9 | 73/96% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 outlier remeasure |
| 2026-12-23 | 0.8.9 | code_python | 32768 | 1 | 8219.5 | 235.0 | 3986.6 | 4.29 | 39.7 | 41.2 | 82/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 outlier remeasure |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 3476.5 | 121.5 | 1178.2 | 8.30 | 38.0 | 39.3 | 62/96% | 0 | MTP, PLE-SSD, A8 | Korean context scenario (4k); oMLX 0.8.9 outlier remeasure 4/5; representative of 5-run variance check (medians PP 3943.4, TG 124.8) |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 2193.4 | 186.7 | 466.9 | 5.40 | 37.8 | 38.4 | 60/87% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 4441.9 | 179.9 | 922.1 | 5.60 | 37.7 | 39.0 | 83/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 32768 | 1 | 8188.7 | 243.6 | 4001.6 | 4.14 | 39.7 | 41.5 | 84/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 4025.5 | 148.7 | 1017.5 | 6.78 | 38.0 | 39.2 | 72/100% | 0 | MTP, PLE-SSD, A8 | Korean context scenario (4k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 65536 | 1 | 8973.3 | 177.0 | 7303.4 | 5.69 | 40.7 | 42.8 | 91/100% | 0 | MTP, PLE-SSD, A8 | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 131072 | 1 | 9419.3 | 155.4 | 13915.2 | 6.49 | 42.3 | 44.8 | 97/100% | 0 | MTP, PLE-SSD, A8 | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 2074.9 | 190.5 | 493.5 | 5.29 | 37.8 | 38.5 | 65/90% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 4443.3 | 177.3 | 921.8 | 5.69 | 37.7 | 39.2 | 74/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 32768 | 1 | 8278.4 | 235.0 | 3958.3 | 4.29 | 39.7 | 41.6 | 82/100% | 0 | MTP, PLE-SSD, A8 | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 3947.1 | 119.9 | 1037.7 | 8.41 | 38.0 | 39.4 | 67/100% | 0 | MTP, PLE-SSD, A8 | Korean context scenario (4k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 65536 | 1 | 8790.4 | 186.5 | 7455.4 | 5.40 | 40.7 | 42.9 | 81/100% | 0 | MTP, PLE-SSD, A8 | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 131072 | 1 | 9072.4 | 154.2 | 14447.3 | 6.53 | 42.3 | 44.9 | 88/100% | 0 | MTP, PLE-SSD, A8 | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 3/3 |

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
| 2026-12-19 | 0.8.7 | code_python | 1024 | 1 | 6826.8 | 170.9 | 150.0 | 5.90 | 27.7 | 28.9 | 85/88% | 0 | MTP | baseline code scenario (1k/4k/32k) |
| 2026-12-19 | 0.8.7 | code_python | 4096 | 1 | 7870.3 | 140.9 | 520.4 | 7.15 | 28.5 | 30.0 | 90/97% | 0 | MTP | baseline code scenario (1k/4k/32k) |
| 2026-12-19 | 0.8.7 | code_python | 32768 | 1 | 6416.2 | 114.1 | 5107.0 | 8.84 | 29.1 | 30.5 | 77/100% | 0 | MTP | baseline code scenario (1k/4k/32k) |
| 2026-12-19 | 0.8.7 | novel_ko | 4096 | 1 | 7819.2 | 97.4 | 523.8 | 10.34 | 28.4 | 29.6 | 86/97% | 0 | MTP | Korean context scenario (4k) |
| 2026-12-19 | 0.8.6rc2 | code_python | 1024 | 1 | 6807.7 | 183.0 | 150.4 | 5.51 | 27.7 | 28.9 | 83/88% | 0 | MTP | baseline code scenario (1k/4k/32k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-19 | 0.8.6rc2 | code_python | 4096 | 1 | 7836.5 | 104.8 | 522.7 | 9.62 | 28.5 | 30.2 | 90/98% | 0 | MTP | baseline code scenario (1k/4k/32k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-19 | 0.8.6rc2 | code_python | 32768 | 1 | 6395.6 | 120.6 | 5123.5 | 8.36 | 29.1 | 30.6 | 89/100% | 0 | MTP | baseline code scenario (1k/4k/32k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-19 | 0.8.6rc2 | novel_ko | 4096 | 1 | 7787.9 | 93.3 | 525.9 | 10.81 | 28.3 | 29.4 | 69/98% | 0 | MTP | Korean context scenario (4k); 0.8.6rc2 downgrade repro check (final 0.8.6 dmg pulled) |
| 2026-12-22 | 0.8.8 | novel_ko | 4096 | 1 | 7845.5 | 96.2 | 522.1 | 10.48 | 28.4 | 29.6 | 89/98% | 0 | MTP | Korean context scenario (4k); 0.8.8 outlier re-check (max_concurrent=2) |
| 2026-12-22 | 0.8.8 | code_python | 1024 | 1 | 6793.8 | 170.5 | 150.7 | 5.91 | 27.7 | 29.4 | 85/87% | 0 | MTP | baseline code scenario (1k/4k/32k); 0.8.8 outlier re-check #2 (max_concurrent=4) |
| 2026-12-22 | 0.8.8 | code_python | 32768 | 1 | 6358.4 | 112.2 | 5153.5 | 8.99 | 29.3 | 31.3 | 96/100% | 0 | MTP | baseline code scenario (1k/4k/32k); 0.8.8 outlier re-check #2 (max_concurrent=4) |
| 2026-12-22 | 0.8.8 | code_python | 65536 | 1 | 5155.4 | 93.0 | 12712.2 | 10.83 | 29.5 | 32.5 | 77/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.8 long-ctx 64k/128k |
| 2026-12-22 | 0.8.8 | code_python | 131072 | 1 | 3715.1 | 63.0 | 35280.6 | 15.99 | 32.2 | 34.9 | 76/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.8 long-ctx 64k/128k |
| 2026-12-23 | 0.8.9 | code_python | 65536 | 1 | 5164.5 | 86.4 | 12689.7 | 11.67 | 29.5 | 31.3 | 71/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.9 full model throughput re-benchmark (accuracy deferred) |
| 2026-12-23 | 0.8.9 | code_python | 131072 | 1 | 3715.8 | 61.5 | 35274.2 | 16.39 | 31.0 | 32.4 | 83/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.9 full model throughput re-benchmark (accuracy deferred) |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 6864.6 | 163.7 | 149.2 | 6.16 | 27.7 | 29.0 | 88/88% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 outlier remeasure |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 7864.8 | 121.0 | 520.8 | 8.33 | 28.3 | 29.8 | 90/98% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 outlier remeasure |
| 2026-12-23 | 0.8.9 | code_python | 32768 | 1 | 6410.2 | 115.3 | 5111.8 | 8.74 | 28.8 | 30.3 | 68/100% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 outlier remeasure |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 7835.3 | 96.4 | 522.8 | 10.45 | 28.4 | 29.7 | 69/98% | 0 | MTP | Korean context scenario (4k); oMLX 0.8.9 outlier remeasure |
| 2026-12-23 | 0.8.8 | code_python | 4096 | 1 | 7759.7 | 146.1 | 527.9 | 6.90 | 28.4 | 29.3 | 90/100% | 0 | MTP | single 4k remeasure; oMLX 0.8.8 gemma 4k swap remeasure 2/2 |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 6628.7 | 247.6 | 154.5 | 4.07 | 27.7 | 29.0 | 54/88% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 7777.5 | 105.4 | 526.6 | 9.57 | 28.3 | 30.0 | 88/98% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 32768 | 1 | 6386.8 | 111.5 | 5130.6 | 9.04 | 28.8 | 30.7 | 64/100% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 7809.1 | 93.4 | 524.5 | 10.79 | 28.4 | 29.6 | 57/100% | 0 | MTP | Korean context scenario (4k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 65536 | 1 | 5161.2 | 86.4 | 12697.9 | 11.67 | 29.5 | 31.6 | 68/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 131072 | 1 | 3723.6 | 61.8 | 35200.3 | 16.32 | 31.0 | 32.7 | 72/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 6859.7 | 170.5 | 149.3 | 5.91 | 27.7 | 29.3 | 84/88% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 7894.5 | 149.9 | 518.8 | 6.73 | 28.3 | 30.2 | 89/98% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 32768 | 1 | 6389.9 | 114.1 | 5128.1 | 8.84 | 28.8 | 30.7 | 82/100% | 0 | MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 7804.6 | 110.6 | 524.8 | 9.12 | 28.4 | 29.8 | 86/97% | 0 | MTP | Korean context scenario (4k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 65536 | 1 | 5156.0 | 91.3 | 12710.6 | 11.05 | 29.5 | 31.7 | 81/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 131072 | 1 | 3725.4 | 58.6 | 35182.9 | 17.21 | 31.0 | 32.9 | 86/100% | 0 | MTP | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 3/3 |

## `muse-glimmer-1.5-splash`

- size: `29.5 GB` · ctx: `1M`

| date | version | profile | prompt | batch | PP tok/s | TG tok/s | TTFT ms | TPOT ms | peak GB | phys GB | GPU% | therm | flags | notes |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---|
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 1891.8 | 109.3 | 541.3 | 9.22 | 32.6 | 0.7 | 99/100% | 0 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 clean quick bench (Unsloth Q8_0) |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 2022.6 | 260.7 | 2025.1 | 3.87 | 32.7 | 0.7 | 99/100% | 0 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 clean quick bench (Unsloth Q8_0) |
| 2026-12-23 | 0.8.9 | code_python | 32806 | 1 | 1886.6 | 233.5 | 17388.7 | 4.32 | 33.1 | 0.7 | 99/100% | 0 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 clean quick bench (Unsloth Q8_0) |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 2029.7 | 331.4 | 2018.0 | 3.04 | 32.7 | 0.5 | 99/100% | 0 | no-MTP | Korean context scenario (4k); oMLX 0.8.9 clean quick bench (Unsloth Q8_0) |
| 2026-12-23 | 0.8.9 | code_python | 65574 | 1 | 1762.7 | 239.6 | 37200.2 | 4.21 | 33.1 | 0.5 | 99/100% | 0 | no-MTP | long-context sweep (64k/128k); oMLX 0.8.9 clean quick bench (Unsloth Q8_0) |
| 2026-12-23 | 0.8.9 | code_python | 131110 | 1 | 1532.7 | 221.3 | 85543.4 | 4.56 | 34.0 | 0.5 | 99/100% | 2 | no-MTP | long-context sweep (64k/128k); oMLX 0.8.9 clean quick bench (Unsloth Q8_0) |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 1895.1 | 124.0 | 540.3 | 8.13 | 32.6 | 0.9 | 94/100% | 0 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 2003.5 | 243.6 | 2044.4 | 4.14 | 32.7 | 1.1 | 95/100% | 0 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 32806 | 1 | 1887.4 | 250.0 | 17381.8 | 4.03 | 33.1 | 1.1 | 98/100% | 0 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 2019.4 | 331.0 | 2028.3 | 3.04 | 32.7 | 0.9 | 97/100% | 0 | no-MTP | Korean context scenario (4k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 65574 | 1 | 1764.7 | 80.0 | 37159.7 | 12.60 | 33.2 | 0.9 | 99/100% | 0 | no-MTP | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 131110 | 1 | 1537.6 | 75.1 | 85271.7 | 13.42 | 34.0 | 0.9 | 99/100% | 2 | no-MTP | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 2/3 |
| 2026-12-23 | 0.8.9 | code_python | 1024 | 1 | 1894.3 | 103.3 | 540.6 | 9.76 | 32.6 | 1.2 | 99/100% | 0 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 4096 | 1 | 2004.2 | 243.1 | 2043.7 | 4.15 | 32.7 | 1.2 | 90/100% | 0 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 32806 | 1 | 1886.3 | 102.5 | 17391.3 | 9.83 | 33.1 | 1.4 | 98/100% | 0 | no-MTP | baseline code scenario (1k/4k/32k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | novel_ko | 4096 | 1 | 2031.5 | 331.4 | 2016.2 | 3.04 | 32.7 | 1.0 | 99/100% | 0 | no-MTP | Korean context scenario (4k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 65574 | 1 | 1764.6 | 74.8 | 37160.5 | 13.47 | 33.2 | 1.0 | 99/100% | 0 | no-MTP | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 3/3 |
| 2026-12-23 | 0.8.9 | code_python | 131110 | 1 | 1541.4 | 70.1 | 85060.7 | 14.39 | 34.0 | 1.0 | 99/100% | 2 | no-MTP | long-context sweep (64k/128k); oMLX 0.8.9 repeat run 3/3 |
