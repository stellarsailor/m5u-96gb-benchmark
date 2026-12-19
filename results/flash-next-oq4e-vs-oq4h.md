> 🌐 **English** · [한국어](../docs/ko/results/flash-next-oq4e-vs-oq4h.md) · [日本語](../docs/ja/results/flash-next-oq4e-vs-oq4h.md)

# Qwen3.8-Flash-Next oQ4e vs oQ4h

Comparison on **oMLX 0.8.6**, Mac Studio M5 Ultra 96GB, recorded 2026-12-18. Contaminated runs marked `valid: false` are excluded.

- `oQ4e-mtp`: oQe mixed-precision (standard MLX), A8 prefill enabled
- `oQ4h-mtp`: oQh v2 trellis mixed-precision (oMLX-only), A8 prefill unsupported
- Both: MTP enabled, `max_context_window = 196608` (192k), ~105 GB weights, PLE SSD offload

## Throughput (single request, `PP / TG` tok/s)

| profile | prompt | oQ4e PP / TG | oQ4h PP / TG | PP Δ | TG Δ | peak GB (oQ4e / oQ4h) |
|---|---:|---|---|---:|---:|---|
| code_python | 1024 | 1985.0 / 155.2 | 1955.2 / 130.8 | -1.5% | -15.7% | 71.9 / 72.9 |
| code_python | 4096 | 3643.5 / 142.1 | 3131.9 / 116.1 | -14.0% | -18.3% | 72.3 / 73.1 |
| code_python | 32768 | 4981.6 / 143.9 | 4166.2 / 125.5 | -16.4% | -12.8% | 74.7 / 75.7 |
| code_python | 65536 | 5114.8 / 123.5 | 4171.1 / 113.9 | -18.5% | -7.8% | 75.7 / 76.8 |
| code_python | 131072 | 5199.5 / 102.4 | blocked | - | - | 77.7 / - |
| novel_ko | 4096 | 2763.9 / 103.7 | 2694.5 / 87.7 | -2.5% | -15.4% | 72.4 / 73.2 |

- Average over the 5 comparable points: **PP -10.6%, TG -14.0%**.
- oQ4h at 128k is rejected by oMLX's prefill memory guard: estimated peak 87.65 GB vs limit 87.34 GB (0.31 GB over). oQ4e passes at 77.7 GB peak.
- oQ4h resident memory is ~0.8-1.1 GB higher than oQ4e.

## Accuracy — deep, thinking off (2,300 questions)

| benchmark | oQ4e | oQ4h | delta |
|---|---:|---:|---:|
| kmmlu (500) | 65.40% (327) | 67.00% (335) | +1.60%p (+8) |
| gsm8k (300) | 94.00% (282) | 94.00% (282) | 0 |
| arc_challenge (400) | 97.50% (390) | 97.50% (390) | 0 |
| hellaswag (400) | 94.25% (377) | 94.75% (379) | +0.50%p (+2) |
| truthfulqa (300) | 94.33% (283) | 95.33% (286) | +1.00%p (+3) |
| winogrande (400) | 90.25% (361) | 89.50% (358) | -0.75%p (-3) |
| **Total (2,300)** | **87.83% (2020)** | **88.26% (2030)** | **+0.43%p (+10)** |

The +10-question difference is within the ~±1.4%p 95% confidence interval, so the two are statistically tied.

## Accuracy — thinking on (300 questions)

| benchmark | oQ4e | oQ4h | delta |
|---|---:|---:|---:|
| kmmlu (100) | 75.0% (75) | 74.0% (74) | -1 |
| gsm8k (100) | 98.0% (98) | 96.0% (96) | -2 |
| arc_challenge (50) | 92.0% (46) | 92.0% (46) | 0 |
| truthfulqa (50) | 96.0% (48) | 94.0% (47) | -1 |
| **Total (300)** | **89.0% (267)** | **87.7% (263)** | **-1.3%p (-4)** |

## Verdict

`oQ4e` is the recommended default: faster across every measured point, lower memory, passes 128k, and accuracy is statistically tied with `oQ4h`. `oQ4h` (oQh v2 trellis) has no measured accuracy advantage and is 10-18% slower.

Detailed data: [latest.md](latest.md) · [accuracy.md](accuracy.md) · [by-model.md](by-model.md) · [diff.md](diff.md)
