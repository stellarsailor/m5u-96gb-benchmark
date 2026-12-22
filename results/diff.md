> 🌐 **English** · [한국어](../docs/ko/results/diff.md) · [日本語](../docs/ja/results/diff.md)

# Cross-Version Benchmark Diff

Comparing oMLX **`0.8.7` → `0.8.8`** (28 matched points).

| model | profile | prompt | batch | PP (0.8.7 → 0.8.8) | PP Δ% | TG (0.8.7 → 0.8.8) | TG Δ% | Peak GB Δ |
|---|---|---:|---:|---|---:|---|---:|---:|
| `Inkling-2-Mini-oQ4e-mtp` | code_python | 1024 | 1 | 3612.4 → 3592.6 | -0.5% | 95.0 → 81.0 | -14.7% | -0.1 |
| `Inkling-2-Mini-oQ4e-mtp` | code_python | 4096 | 1 | 4606.9 → 4585.0 | -0.5% | 128.3 → 123.2 | -4.0% | +0.2 |
| `Inkling-2-Mini-oQ4e-mtp` | code_python | 32768 | 1 | 4233.6 → 4265.2 | +0.7% | 123.8 → 115.8 | -6.5% | +0.2 |
| `Inkling-2-Mini-oQ4e-mtp` | novel_ko | 4096 | 1 | 4534.1 → 4567.1 | +0.7% | 86.3 → 91.4 | +5.9% | +0.2 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 1024 | 1 | 3536.1 → 3177.8 | -10.1% | 122.9 → 141.3 | +15.0% | +0.4 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 4096 | 1 | 4571.1 → 4368.5 | -4.4% | 133.2 → 143.6 | +7.8% | +0.4 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 32768 | 1 | 4623.8 → 4558.8 | -1.4% | 144.2 → 131.2 | -9.0% | +0.5 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | novel_ko | 4096 | 1 | 4640.1 → 4577.4 | -1.4% | 111.4 → 175.8 | +57.8% | +0.4 |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 1024 | 1 | 6659.5 → 6684.5 | +0.4% | 256.1 → 254.2 | -0.7% | +0.0 |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 4096 | 1 | 9362.9 → 9326.1 | -0.4% | 210.8 → 226.9 | +7.6% | +0.0 |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 32768 | 1 | 6846.9 → 6819.2 | -0.4% | 330.7 → 324.9 | -1.8% | +0.0 |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | novel_ko | 4096 | 1 | 9125.0 → 9349.8 | +2.5% | 203.0 → 203.3 | +0.1% | +0.0 |
| `Qwen3.8-27B-oQ8e-mtp` | code_python | 1024 | 1 | 1856.3 → 1856.9 | +0.0% | 83.3 → 86.2 | +3.5% | +0.0 |
| `Qwen3.8-27B-oQ8e-mtp` | code_python | 4096 | 1 | 1985.3 → 1979.2 | -0.3% | 78.9 → 72.6 | -8.0% | +0.0 |
| `Qwen3.8-27B-oQ8e-mtp` | code_python | 32768 | 1 | 1698.6 → 1700.9 | +0.1% | 138.7 → 151.3 | +9.1% | +0.0 |
| `Qwen3.8-27B-oQ8e-mtp` | novel_ko | 4096 | 1 | 1957.7 → 1962.7 | +0.3% | 57.0 → 55.9 | -1.9% | +0.0 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 1024 | 1 | 1999.6 → 1749.2 | -12.5% | 162.8 → 134.7 | -17.3% | +0.0 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 4096 | 1 | 3373.0 → 2903.6 | -13.9% | 126.7 → 159.4 | +25.8% | -0.2 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 32768 | 1 | 5117.9 → 5017.8 | -2.0% | 139.1 → 135.2 | -2.8% | -0.2 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | novel_ko | 4096 | 1 | 2830.2 → 2422.4 | -14.4% | 105.7 → 110.2 | +4.3% | -0.2 |
| `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 1024 | 1 | 2858.8 → 2453.3 | -14.2% | 194.2 → 190.5 | -1.9% | +0.0 |
| `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 4096 | 1 | 5203.6 → 4425.0 | -15.0% | 172.4 → 169.9 | -1.5% | -0.2 |
| `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 32768 | 1 | 8474.2 → 8222.1 | -3.0% | 230.7 → 227.9 | -1.2% | -0.2 |
| `Qwen4-35B-A3B-oQ8e-mtp` | novel_ko | 4096 | 1 | 4688.8 → 3433.0 | -26.8% | 125.1 → 147.1 | +17.6% | -0.1 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 1024 | 1 | 6826.8 → 6793.8 | -0.5% | 170.9 → 170.5 | -0.2% | +0.0 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 4096 | 1 | 7870.3 → 7832.8 | -0.5% | 140.9 → 159.8 | +13.4% | +0.2 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 32768 | 1 | 6416.2 → 6358.4 | -0.9% | 114.1 → 112.2 | -1.7% | +0.2 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | novel_ko | 4096 | 1 | 7819.2 → 7845.5 | +0.3% | 97.4 → 96.2 | -1.2% | +0.0 |

- **Mean Δ (0.8.7 → 0.8.8)**: PP `-4.2%`, TG `+3.3%`

> Note: Throughput is single-run; run-to-run variance can reach ±10–20% from GPU clocks and background cache scans. Values differing by >20% between versions were re-measured, and earlier duplicate rows were marked `valid: false`.
