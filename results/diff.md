> 🌐 **English** · [한국어](../docs/ko/results/diff.md) · [日本語](../docs/ja/results/diff.md)

# Cross-Version Benchmark Diff

Comparing oMLX **`0.8.8` → `0.8.9`** (36 matched points).

| model | profile | prompt | batch | PP (0.8.8 → 0.8.9) | PP Δ% | TG (0.8.8 → 0.8.9) | TG Δ% | Peak GB Δ |
|---|---|---:|---:|---|---:|---|---:|---:|
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 1024 | 1 | 3177.8 → 3591.5 | +13.0% | 141.3 → 137.7 | -2.5% | +0.0 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 4096 | 1 | 4368.5 → 3843.7 | -12.0% | 143.6 → 135.4 | -5.7% | +0.0 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 32768 | 1 | 4558.8 → 4551.9 | -0.2% | 131.2 → 149.7 | +14.1% | +0.0 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 65536 | 1 | 4559.9 → 4577.7 | +0.4% | 166.3 → 187.4 | +12.7% | +0.0 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 131072 | 1 | 4366.9 → 4375.0 | +0.2% | 221.8 → 217.9 | -1.8% | +0.0 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | novel_ko | 4096 | 1 | 4577.4 → 4624.7 | +1.0% | 175.8 → 167.9 | -4.5% | -0.1 |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 1024 | 1 | 6684.5 → 6681.9 | -0.0% | 254.2 → 266.3 | +4.8% | +0.0 |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 4096 | 1 | 9326.1 → 9385.3 | +0.6% | 226.9 → 227.4 | +0.2% | +0.0 |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 32768 | 1 | 6819.2 → 6829.3 | +0.1% | 324.9 → 335.8 | +3.4% | +0.0 |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 65536 | 1 | 5344.8 → 5444.8 | +1.9% | 195.0 → 206.6 | +5.9% | +0.0 |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 131072 | 1 | 3690.6 → 3676.9 | -0.4% | 161.3 → 184.8 | +14.6% | +0.0 |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | novel_ko | 4096 | 1 | 9349.8 → 9227.3 | -1.3% | 203.3 → 221.0 | +8.7% | +0.0 |
| `Qwen3.8-27B-oQ8e-mtp` | code_python | 1024 | 1 | 1856.9 → 1724.7 | -7.1% | 86.2 → 85.6 | -0.7% | +0.0 |
| `Qwen3.8-27B-oQ8e-mtp` | code_python | 4096 | 1 | 1979.2 → 1989.2 | +0.5% | 72.6 → 64.7 | -10.9% | +0.0 |
| `Qwen3.8-27B-oQ8e-mtp` | code_python | 32768 | 1 | 1700.9 → 1701.4 | +0.0% | 151.3 → 151.5 | +0.1% | +0.0 |
| `Qwen3.8-27B-oQ8e-mtp` | code_python | 65536 | 1 | 1424.8 → 1428.5 | +0.3% | 69.4 → 67.8 | -2.3% | +0.0 |
| `Qwen3.8-27B-oQ8e-mtp` | code_python | 131072 | 1 | 1073.0 → 1076.3 | +0.3% | 69.4 → 68.9 | -0.7% | +0.0 |
| `Qwen3.8-27B-oQ8e-mtp` | novel_ko | 4096 | 1 | 1962.7 → 1962.5 | -0.0% | 55.9 → 56.7 | +1.4% | +0.0 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 1024 | 1 | 1749.2 → 1756.8 | +0.4% | 134.7 → 139.4 | +3.5% | +0.2 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 4096 | 1 | 2903.6 → 2974.3 | +2.4% | 159.4 → 143.5 | -10.0% | +0.0 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 32768 | 1 | 5017.8 → 4972.7 | -0.9% | 135.2 → 137.9 | +2.0% | +0.2 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 65536 | 1 | 4908.9 → 5046.1 | +2.8% | 130.3 → 128.5 | -1.4% | +0.3 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 131072 | 1 | 5163.7 → 5178.9 | +0.3% | 101.6 → 106.3 | +4.6% | +0.2 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | novel_ko | 4096 | 1 | 2422.4 → 2571.4 | +6.2% | 110.2 → 107.7 | -2.3% | +0.3 |
| `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 1024 | 1 | 2453.3 → 2232.6 | -9.0% | 190.5 → 197.9 | +3.9% | +0.2 |
| `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 4096 | 1 | 4425.0 → 4440.1 | +0.3% | 169.9 → 168.2 | -1.0% | +0.0 |
| `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 32768 | 1 | 8222.1 → 8219.5 | -0.0% | 227.9 → 235.0 | +3.1% | +0.2 |
| `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 65536 | 1 | 8343.2 → 8751.3 | +4.9% | 184.4 → 182.1 | -1.2% | +0.3 |
| `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 131072 | 1 | 9381.7 → 9044.5 | -3.6% | 153.6 → 155.1 | +1.0% | +0.2 |
| `Qwen4-35B-A3B-oQ8e-mtp` | novel_ko | 4096 | 1 | 3433.0 → 3476.5 | +1.3% | 147.1 → 121.5 | -17.4% | +0.2 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 1024 | 1 | 6793.8 → 6864.6 | +1.0% | 170.5 → 163.7 | -4.0% | +0.0 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 4096 | 1 | 7759.7 → 7864.8 | +1.4% | 146.1 → 121.0 | -17.2% | -0.1 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 32768 | 1 | 6358.4 → 6410.2 | +0.8% | 112.2 → 115.3 | +2.8% | -0.5 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 65536 | 1 | 5155.4 → 5164.5 | +0.2% | 93.0 → 86.4 | -7.1% | +0.0 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 131072 | 1 | 3715.1 → 3715.8 | +0.0% | 63.0 → 61.5 | -2.4% | -1.2 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | novel_ko | 4096 | 1 | 7845.5 → 7835.3 | -0.1% | 96.2 → 96.4 | +0.2% | +0.0 |

- **Mean Δ (0.8.8 → 0.8.9)**: PP `+0.2%`, TG `-0.2%`

> Note: Throughput is single-run; run-to-run variance can reach ±10–20% from GPU clocks and background cache scans. Values differing by >20% between versions were re-measured, and earlier duplicate rows were marked `valid: false`.
