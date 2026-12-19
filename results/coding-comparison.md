> 🌐 **English** · [한국어](../docs/ko/results/coding-comparison.md) · [日本語](../docs/ja/results/coding-comparison.md)

# Coding Model Evaluation — oMLX 0.8.6

Comparison of six installed models for coding, measured on Mac Studio M5 Ultra 96 GB with oMLX 0.8.6 on 2026-12-18/19.

All LiveCodeBench runs use `livecodebench:100`, batch 8, deterministic sampling, thinking off. Contaminated runs (`valid: false`) are excluded. Throughput values are the cleanest single-request `PP / TG` tok/s at 4k `code_python`.

| model | quant | LiveCodeBench (100) | LCB time | code 4k PP / TG | 32k PP / TG | 128k PP / TG | peak GB (4k) |
|---|---|---:|---:|---|---|---|---:|
| `Qwen3.8-Flash-Next-oQ4h-mtp` | oQ4h-mtp | **89.0%** (89/100) | 17.6 min | 3131.9 / 116.1 | 4166.2 / 125.5 | blocked | 73.1 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | oQ4e-mtp | **87.0%** (87/100) | 26.4 min | 4666.6 / 129.7 | 4970.9 / 134.7 | 4723.5 / 164.4 | 57.8 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | oQ4e-mtp | **86.0%** (86/100) | 15.8 min | 3643.5 / 142.1 | 4981.6 / 143.9 | 5199.5 / 102.4 | 72.3 |
| `Qwen3.8-27B-oQ8e-mtp` | oQ8e-mtp | **85.0%** (85/100) | 28.2 min | 1980.1 / 68.5 | 1698.0 / 129.8 | - | 31.3 |
| `Inkling-2-Mini-oQ4e-mtp` | oQ4e-mtp | 73.0% (73/100) | 57.9 min | 3406.8 / 131.2 | 4257.4 / 138.0 | - | 19.7 |
| `Qwen4-35B-A3B-oQ8e-mtp` | oQ8e-mtp | 63.0% (63/100) | 5.7 min | 5168.1 / 163.5 | 7003.3 / 223.1 | - | 39.7 |

## Reading the top four

The top four models sit within 4 questions of each other (85–89 out of 100). With 100 questions, the 95% confidence interval is roughly ±6–7 percentage points, so the ranking is not statistically separable.

- **Flash-Next oQ4e** is the recommended default for coding: tied at the top, fastest of the four (15.8 min), 192k context, A8 prefill.
- **NemoChonk oQ4e** is the long-context alternative: tied at the top, 1M context, only ~57 GB weights and ~58–59 GB peak RAM, but code generation takes about 1.7× longer.
- **Flash-Next oQ4h** is 3 questions ahead of oQ4e here, but earlier throughput measurements show it 10–18% slower with higher memory and 128k blocked by the prefill guard. Not recommended as a default.
- **Qwen3.8-27B oQ8e** reaches 85% with higher precision, but is much slower and capped at 256k.

The lower two are a step below: **Qwen4-35B-oQ8e** is very fast (5.7 min) but only 63%, suitable as a quick helper; **Inkling-2-Mini-oQ4e** is 73% and very slow (57.9 min), so not recommended for coding.

## Related reports

- [latest.md](latest.md) · [accuracy.md](accuracy.md) · [by-model.md](by-model.md) · [diff.md](diff.md)
- [flash-next-oq4e-vs-oq4h.md](flash-next-oq4e-vs-oq4h.md) — detailed oQ4e vs oQ4h comparison

Note: LiveCodeBench measures code generation with sandboxed execution; agentic coding (repository edits, tool use) is not measured yet.
