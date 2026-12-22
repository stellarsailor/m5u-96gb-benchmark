> 🌐 **English** · [한국어](../docs/ko/results/diff.md) · [日本語](../docs/ja/results/diff.md)

# Cross-Version Benchmark Diff

Comparing oMLX **`0.8.7` → `0.8.8`** (32 matched points).

| model | profile | prompt | batch | PP (0.8.7 → 0.8.8) | PP Δ% | TG (0.8.7 → 0.8.8) | TG Δ% | Peak GB Δ |
|---|---|---:|---:|---|---:|---|---:|---:|
| `Inkling-2-Mini-oQ4e-mtp` | code_python | 1024 | 1 | 3612.4 → 3592.6 | -0.5% | 95.0 → 81.0 | -14.7% | -0.1 |
| `Inkling-2-Mini-oQ4e-mtp` | code_python | 4096 | 1 | 4606.9 → 4585.0 | -0.5% | 128.3 → 123.2 | -4.0% | +0.2 |
| `Inkling-2-Mini-oQ4e-mtp` | code_python | 32768 | 1 | 4233.6 → 4265.2 | +0.7% | 123.8 → 115.8 | -6.5% | +0.2 |
| `Inkling-2-Mini-oQ4e-mtp` | novel_ko | 4096 | 1 | 4534.1 → 4567.1 | +0.7% | 86.3 → 91.4 | +5.9% | +0.2 |
| `Muse-Glimmer-1.5-30B-MLX-4bit` | code_python | 1024 | 1 | 1663.2 → 1674.5 | +0.7% | 58.0 → 57.1 | -1.6% | +0.0 |
| `Muse-Glimmer-1.5-30B-MLX-4bit` | code_python | 4096 | 1 | 1654.3 → 1662.3 | +0.5% | 57.5 → 56.5 | -1.7% | +0.0 |
| `Muse-Glimmer-1.5-30B-MLX-4bit` | code_python | 32768 | 1 | 1709.9 → 1711.5 | +0.1% | 54.0 → 53.9 | -0.2% | +0.0 |
| `Muse-Glimmer-1.5-30B-MLX-4bit` | novel_ko | 4096 | 1 | 1818.0 → 1818.9 | +0.0% | 57.3 → 56.6 | -1.2% | +0.0 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 1024 | 1 | 3536.1 → 3177.8 | -10.1% | 122.9 → 141.3 | +15.0% | +0.4 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 4096 | 1 | 4571.1 → 4368.5 | -4.4% | 133.2 → 143.6 | +7.8% | +0.4 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | code_python | 32768 | 1 | 4623.8 → 4558.8 | -1.4% | 144.2 → 131.2 | -9.0% | +0.5 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | novel_ko | 4096 | 1 | 4640.1 → 4625.4 | -0.3% | 111.4 → 177.3 | +59.2% | +0.4 |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 1024 | 1 | 6659.5 → 6467.4 | -2.9% | 256.1 → 133.3 | -48.0% | +0.0 |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 4096 | 1 | 9362.9 → 9425.5 | +0.7% | 210.8 → 156.8 | -25.6% | +0.0 |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | code_python | 32768 | 1 | 6846.9 → 6893.1 | +0.7% | 330.7 → 226.5 | -31.5% | +0.0 |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | novel_ko | 4096 | 1 | 9125.0 → 9346.7 | +2.4% | 203.0 → 241.2 | +18.8% | +0.0 |
| `Qwen3.8-27B-oQ8e-mtp` | code_python | 1024 | 1 | 1856.3 → 1856.9 | +0.0% | 83.3 → 86.2 | +3.5% | +0.0 |
| `Qwen3.8-27B-oQ8e-mtp` | code_python | 4096 | 1 | 1985.3 → 1979.2 | -0.3% | 78.9 → 72.6 | -8.0% | +0.0 |
| `Qwen3.8-27B-oQ8e-mtp` | code_python | 32768 | 1 | 1698.6 → 1700.9 | +0.1% | 138.7 → 151.3 | +9.1% | +0.0 |
| `Qwen3.8-27B-oQ8e-mtp` | novel_ko | 4096 | 1 | 1957.7 → 1962.7 | +0.3% | 57.0 → 55.9 | -1.9% | +0.0 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 1024 | 1 | 1999.6 → 1736.4 | -13.2% | 162.8 → 134.5 | -17.4% | +0.0 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 4096 | 1 | 3373.0 → 2892.2 | -14.3% | 126.7 → 134.0 | +5.8% | -0.2 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | code_python | 32768 | 1 | 5117.9 → 4989.7 | -2.5% | 139.1 → 122.3 | -12.1% | -0.2 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | novel_ko | 4096 | 1 | 2830.2 → 2449.7 | -13.4% | 105.7 → 150.8 | +42.7% | -0.2 |
| `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 1024 | 1 | 2858.8 → 2095.2 | -26.7% | 194.2 → 177.1 | -8.8% | +0.0 |
| `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 4096 | 1 | 5203.6 → 4380.3 | -15.8% | 172.4 → 173.8 | +0.8% | -0.2 |
| `Qwen4-35B-A3B-oQ8e-mtp` | code_python | 32768 | 1 | 8474.2 → 8282.3 | -2.3% | 230.7 → 222.4 | -3.6% | -0.2 |
| `Qwen4-35B-A3B-oQ8e-mtp` | novel_ko | 4096 | 1 | 4688.8 → 3922.0 | -16.4% | 125.1 → 126.1 | +0.8% | -0.1 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 1024 | 1 | 6826.8 → 6866.5 | +0.6% | 170.9 → 196.9 | +15.2% | +0.0 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 4096 | 1 | 7870.3 → 4273.8 | -45.7% | 140.9 → 134.7 | -4.4% | +0.0 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | code_python | 32768 | 1 | 6416.2 → 6388.9 | -0.4% | 114.1 → 115.9 | +1.6% | +0.0 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | novel_ko | 4096 | 1 | 7819.2 → 7851.3 | +0.4% | 97.4 → 170.6 | +75.2% | +0.0 |

- **Mean Δ (0.8.7 → 0.8.8)**: PP `-5.1%`, TG `+1.9%`
