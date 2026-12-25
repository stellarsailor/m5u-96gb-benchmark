> 🌐 **English** · [한국어](../docs/ko/results/diff.md) · [日本語](../docs/ja/results/diff.md)

# Cross-Version Benchmark Diff

Comparing oMLX **`0.8.8` → `0.8.9`** (36 matched points).

| model | profile | prompt | batch | PP (0.8.8 → 0.8.9) | PP Δ% | TG (0.8.8 → 0.8.9) | TG Δ% | Peak GB Δ |
|---|---|---:|---:|---|---:|---|---:|---:|
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 1024 | 1 | 3177.8 → 3591.5 | +13.0% | 141.3 → 137.7 | -2.5% | +0.0 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 4096 | 1 | 4368.5 → 4587.5 | +5.0% | 143.6 → 135.4 | -5.7% | +0.0 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 32768 | 1 | 4558.8 → 4632.7 | +1.6% | 131.2 → 151.8 | +15.7% | +0.0 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 65536 | 1 | 4559.9 → 4567.4 | +0.2% | 166.3 → 173.8 | +4.5% | +0.0 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 131072 | 1 | 4366.9 → 4380.0 | +0.3% | 221.8 → 217.9 | -1.8% | +0.0 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | novel_ko | 4096 | 1 | 4577.4 → 4624.7 | +1.0% | 175.8 → 144.1 | -18.0% | +0.0 |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 1024 | 1 | 6684.5 → 6681.9 | -0.0% | 254.2 → 266.3 | +4.8% | +0.0 |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 4096 | 1 | 9326.1 → 9382.8 | +0.6% | 226.9 → 227.4 | +0.2% | +0.0 |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 32768 | 1 | 6819.2 → 6829.3 | +0.1% | 324.9 → 333.5 | +2.6% | +0.0 |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 65536 | 1 | 5344.8 → 5386.7 | +0.8% | 195.0 → 205.1 | +5.2% | +0.0 |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 131072 | 1 | 3690.6 → 3676.9 | -0.4% | 161.3 → 184.8 | +14.6% | +0.0 |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | novel_ko | 4096 | 1 | 9349.8 → 9154.6 | -2.1% | 203.3 → 221.0 | +8.7% | +0.0 |
| `Qwen3.8-27B-oQ8e-mtp` | code_python | 1024 | 1 | 1856.9 → 1853.4 | -0.2% | 86.2 → 85.6 | -0.7% | +0.0 |
| `Qwen3.8-27B-oQ8e-mtp` | code_python | 4096 | 1 | 1979.2 → 1988.5 | +0.5% | 72.6 → 73.5 | +1.2% | +0.0 |
| `Qwen3.8-27B-oQ8e-mtp` | code_python | 32768 | 1 | 1700.9 → 1700.7 | -0.0% | 151.3 → 154.8 | +2.3% | +0.0 |
| `Qwen3.8-27B-oQ8e-mtp` | code_python | 65536 | 1 | 1424.8 → 1425.7 | +0.1% | 69.4 → 69.4 | +0.0% | +0.0 |
| `Qwen3.8-27B-oQ8e-mtp` | code_python | 131072 | 1 | 1073.0 → 1073.6 | +0.1% | 69.4 → 68.9 | -0.7% | +0.0 |
| `Qwen3.8-27B-oQ8e-mtp` | novel_ko | 4096 | 1 | 1962.7 → 1962.3 | -0.0% | 55.9 → 62.6 | +12.0% | +0.0 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 1024 | 1 | 1749.2 → 1749.7 | +0.0% | 134.7 → 139.4 | +3.5% | +0.2 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 4096 | 1 | 2903.6 → 2974.3 | +2.4% | 159.4 → 141.0 | -11.5% | +0.0 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 32768 | 1 | 5017.8 → 4972.7 | -0.9% | 135.2 → 143.9 | +6.4% | +0.2 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 65536 | 1 | 4908.9 → 5054.3 | +3.0% | 130.3 → 123.9 | -4.9% | +0.4 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 131072 | 1 | 5163.7 → 5178.9 | +0.3% | 101.6 → 99.7 | -1.9% | +0.2 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | novel_ko | 4096 | 1 | 2422.4 → 2519.3 | +4.0% | 110.2 → 107.7 | -2.3% | +0.3 |
| `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 1024 | 1 | 2453.3 → 2193.4 | -10.6% | 190.5 → 190.5 | +0.0% | +0.2 |
| `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 4096 | 1 | 4425.0 → 4441.9 | +0.4% | 169.9 → 177.3 | +4.4% | +0.0 |
| `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 32768 | 1 | 8222.1 → 8219.5 | -0.0% | 227.9 → 235.0 | +3.1% | +0.2 |
| `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 65536 | 1 | 8343.2 → 8790.4 | +5.4% | 184.4 → 182.1 | -1.2% | +0.3 |
| `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 131072 | 1 | 9381.7 → 9072.4 | -3.3% | 153.6 → 155.1 | +1.0% | +0.2 |
| `Qwen4-35B-A3B-oQ8e-mtp` | novel_ko | 4096 | 1 | 3433.0 → 3947.1 | +15.0% | 147.1 → 121.5 | -17.4% | +0.2 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 1024 | 1 | 6793.8 → 6859.7 | +1.0% | 170.5 → 170.5 | +0.0% | +0.0 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 4096 | 1 | 7759.7 → 7864.8 | +1.4% | 146.1 → 121.0 | -17.2% | -0.1 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 32768 | 1 | 6358.4 → 6389.9 | +0.5% | 112.2 → 114.1 | +1.7% | -0.5 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 65536 | 1 | 5155.4 → 5161.2 | +0.1% | 93.0 → 86.4 | -7.1% | +0.0 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 131072 | 1 | 3715.1 → 3723.6 | +0.2% | 63.0 → 61.5 | -2.4% | -1.2 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | novel_ko | 4096 | 1 | 7845.5 → 7809.1 | -0.5% | 96.2 → 96.4 | +0.2% | +0.0 |

- **Mean Δ (0.8.8 → 0.8.9)**: PP `+1.1%`, TG `-0.1%`

> Note: Throughput values are medians across valid repeated runs where available (n=1 if only one run exists); run-to-run variance can reach ±10–20% from GPU clocks and background cache scans. Values differing by >20% between versions were re-measured, and earlier duplicate rows were marked `valid: false`.
