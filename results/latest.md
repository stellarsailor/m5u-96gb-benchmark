> 🌐 **English** · [한국어](../docs/ko/results/latest.md) · [日本語](../docs/ja/results/latest.md)

# Latest Benchmark Results — oMLX 0.8.8

- **Host**: `mac-studio` (M5 Ultra, 96GB)
- **Stack**: oMLX `0.8.8` (build `4426`) · macOS `27.3.1` · mlx `0.32.5` · mlx-lm `0.32.3.dev8+g0d4d3d04f` · mlx-vlm `0.8.1`
- **Baseline**: `gen_len=128`, isolated via `gateway /v1/bench` FIFO + resident-model cleanup

## Leaderboard (Single Request — `PP / TG` tok/s)

| model | quant | size GB | ctx | flags | code 1k | code 4k | code 32k | novel_ko 4k | peak GB |
|---|---|---:|---:|---|---|---|---|---|---:|
| `Qwen4-35B-A3B-oQ8e-mtp` | oQ8e-mtp | 60.7 | 1M | MTP, PLE-SSD, A8 | 2095.2 / **177.1** | 4380.3 / **173.8** | 8282.3 / **222.4** | 3922.0 / **126.1** | 39.5 |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | oQ8e-mtp | 37.8 | 256k | MTP | 6467.4 / **133.3** | 9425.5 / **156.8** | 6893.1 / **226.5** | 9346.7 / **241.2** | 38.6 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | oQ4e-mtp | 57.1 | 1M | MTP | 3177.8 / **141.3** | 4368.5 / **143.6** | 4558.8 / **131.2** | 4625.4 / **177.3** | 58.4 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | oQ8e-mtp | 28.2 | 256k | MTP | 6866.5 / **196.9** | 4273.8 / **134.7** | 6388.9 / **115.9** | 7851.3 / **170.6** | 29.1 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | oQ4e-mtp | 105.3 | 192k | MTP, PLE-SSD, A8 | 1736.4 / **134.5** | 2892.2 / **134.0** | 4989.7 / **122.3** | 2449.7 / **150.8** | 74.5 |
| `Inkling-2-Mini-oQ4e-mtp` | oQ4e-mtp | 16.5 | 1M | MTP | 3592.6 / **81.0** | 4585.0 / **123.2** | 4265.2 / **115.8** | 4567.1 / **91.4** | 20.9 |
| `Qwen3.8-27B-oQ8e-mtp` | oQ8e-mtp | 29.3 | 256k | MTP, A8 | 1856.9 / **86.2** | 1979.2 / **72.6** | 1700.9 / **151.3** | 1962.7 / **55.9** | 33.2 |
| `Muse-Glimmer-1.5-30B-MLX-4bit` | 4bit | 19.1 | 1M | no-MTP | 1674.5 / **57.1** | 1662.3 / **56.5** | 1711.5 / **53.9** | 1818.9 / **56.6** | 15.8 |

## Detailed Measurements (oMLX 0.8.8)

> `peak GB`: MLX active peak · `phys GB`: OS process physical footprint peak · `GPU%`: avg/max · `therm`: macOS thermal pressure max (`0` = nominal)

| date | model | profile | prompt | batch | PP tok/s | TG tok/s | TTFT ms | TPOT ms | peak GB | phys GB | GPU% | therm | flags |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 2026-12-22 | `Inkling-2-Mini-oQ4e-mtp` | code_python | 1024 | 1 | 3592.6 | 81.0 | 285.0 | 12.45 | 18.1 | 18.9 | 92/99% | 0 | MTP |
| 2026-12-22 | `Inkling-2-Mini-oQ4e-mtp` | code_python | 4096 | 1 | 4585.0 | 123.2 | 893.4 | 8.18 | 19.9 | 20.8 | 96/100% | 0 | MTP |
| 2026-12-22 | `Inkling-2-Mini-oQ4e-mtp` | code_python | 32768 | 1 | 4265.2 | 115.8 | 7682.6 | 8.70 | 20.9 | 21.9 | 95/100% | 0 | MTP |
| 2026-12-22 | `Inkling-2-Mini-oQ4e-mtp` | novel_ko | 4096 | 1 | 4567.1 | 91.4 | 896.9 | 11.02 | 20.1 | 21.4 | 94/100% | 0 | MTP |
| 2026-12-22 | `Muse-Glimmer-1.5-30B-MLX-4bit` | code_python | 1024 | 1 | 1674.5 | 57.1 | 611.5 | 17.66 | 15.2 | 15.8 | 99/100% | 0 | no-MTP |
| 2026-12-22 | `Muse-Glimmer-1.5-30B-MLX-4bit` | code_python | 4096 | 1 | 1662.3 | 56.5 | 2464.1 | 17.84 | 15.5 | 16.1 | 100/100% | 0 | no-MTP |
| 2026-12-22 | `Muse-Glimmer-1.5-30B-MLX-4bit` | code_python | 32768 | 1 | 1711.5 | 53.9 | 19145.3 | 18.71 | 15.8 | 16.5 | 100/100% | 0 | no-MTP |
| 2026-12-22 | `Muse-Glimmer-1.5-30B-MLX-4bit` | novel_ko | 4096 | 1 | 1818.9 | 56.6 | 2251.9 | 17.81 | 15.5 | 16.2 | 100/100% | 0 | no-MTP |
| 2026-12-22 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 1024 | 1 | 3177.8 | 141.3 | 322.2 | 7.13 | 56.9 | 58.0 | 85/91% | 0 | MTP |
| 2026-12-22 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 4096 | 1 | 4368.5 | 143.6 | 937.6 | 7.02 | 58.2 | 59.2 | 93/100% | 0 | MTP |
| 2026-12-22 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 32768 | 1 | 4558.8 | 131.2 | 7187.8 | 7.68 | 58.4 | 59.9 | 66/100% | 0 | MTP |
| 2026-12-22 | `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | novel_ko | 4096 | 1 | 4625.4 | 177.3 | 885.5 | 5.68 | 58.3 | 59.2 | 92/100% | 0 | MTP |
| 2026-12-22 | `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 1024 | 1 | 6467.4 | 133.3 | 158.3 | 7.56 | 37.4 | 37.6 | 25/61% | 0 | MTP |
| 2026-12-22 | `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 4096 | 1 | 9425.5 | 156.8 | 434.6 | 6.43 | 38.0 | 39.1 | 69/97% | 0 | MTP |
| 2026-12-22 | `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 32768 | 1 | 6893.1 | 226.5 | 4753.8 | 4.45 | 38.6 | 39.9 | 94/100% | 0 | MTP |
| 2026-12-22 | `Qwen3.6-35B-A3B-oQ8e-mtp` | novel_ko | 4096 | 1 | 9346.7 | 241.2 | 438.2 | 4.18 | 38.1 | 38.6 | 74/94% | 0 | MTP |
| 2026-12-22 | `Qwen3.8-27B-oQ8e-mtp` | code_python | 1024 | 1 | 1856.9 | 86.2 | 551.5 | 11.70 | 30.2 | 31.4 | 87/100% | 0 | MTP, A8 |
| 2026-12-22 | `Qwen3.8-27B-oQ8e-mtp` | code_python | 4096 | 1 | 1979.2 | 72.6 | 2069.6 | 13.88 | 31.3 | 32.5 | 95/100% | 0 | MTP, A8 |
| 2026-12-22 | `Qwen3.8-27B-oQ8e-mtp` | code_python | 32768 | 1 | 1700.9 | 151.3 | 19264.9 | 6.66 | 33.2 | 34.8 | 98/100% | 0 | MTP, A8 |
| 2026-12-22 | `Qwen3.8-27B-oQ8e-mtp` | novel_ko | 4096 | 1 | 1962.7 | 55.9 | 2086.9 | 18.03 | 31.5 | 32.6 | 94/100% | 0 | MTP, A8 |
| 2026-12-22 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 1024 | 1 | 1736.4 | 134.5 | 589.7 | 7.50 | 71.9 | 72.9 | 80/95% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-22 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 4096 | 1 | 2892.2 | 134.0 | 1416.2 | 7.52 | 72.1 | 73.5 | 76/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-22 | `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 32768 | 1 | 4989.7 | 122.3 | 6567.2 | 8.24 | 74.5 | 77.2 | 91/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-22 | `Qwen3.8-Flash-Next-oQ4e-mtp` | novel_ko | 4096 | 1 | 2449.7 | 150.8 | 1672.0 | 6.68 | 72.2 | 73.7 | 71/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-22 | `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 1024 | 1 | 2095.2 | 177.1 | 488.7 | 5.69 | 37.6 | 37.8 | 53/72% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-22 | `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 4096 | 1 | 4380.3 | 173.8 | 935.1 | 5.80 | 37.7 | 38.9 | 80/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-22 | `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 32768 | 1 | 8282.3 | 222.4 | 3956.4 | 4.53 | 39.5 | 41.1 | 89/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-22 | `Qwen4-35B-A3B-oQ8e-mtp` | novel_ko | 4096 | 1 | 3922.0 | 126.1 | 1044.4 | 7.99 | 37.8 | 38.6 | 73/100% | 0 | MTP, PLE-SSD, A8 |
| 2026-12-22 | `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 1024 | 1 | 6866.5 | 196.9 | 149.1 | 5.12 | 27.7 | 28.8 | 79/81% | 0 | MTP |
| 2026-12-22 | `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 4096 | 1 | 4273.8 | 134.7 | 958.4 | 7.48 | 28.5 | 29.8 | 89/98% | 0 | MTP |
| 2026-12-22 | `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 32768 | 1 | 6388.9 | 115.9 | 5128.9 | 8.69 | 29.1 | 30.6 | 74/100% | 0 | MTP |
| 2026-12-22 | `gemma-4-26B-A4B-it-oQ8e-mtp` | novel_ko | 4096 | 1 | 7851.3 | 170.6 | 521.7 | 5.91 | 28.4 | 29.6 | 84/98% | 0 | MTP |

> Note: 8 legacy/verification row(s) marked `valid: false` in `results.jsonl` are preserved for auditability and excluded from the tables above.
