> 🌐 **English** · [한국어](docs/ko/history.md) · [日本語](docs/ja/history.md)

# Local Model Usage History

## 2026-12-23 · oMLX 0.8.9 (build `4515`)

- stack: macos `27.3.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- global settings: burst=`balanced` · chunked_prefill=`False` · max_conc=`4` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- default: `Qwen4-35B-A3B-oQ8e-mtp`
- models (10): `Inkling-2-Mini-UD-Q8_K_XL`, `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-UD-IQ4_XS`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`, `muse-glimmer-1.5-splash`
- change: added: `Inkling-2-Mini-UD-Q8_K_XL`, `Qwen3.8-Flash-Next-UD-IQ4_XS`, `muse-glimmer-1.5-splash`; removed: `Inkling-2-Mini-oQ4e-mtp`, `Muse-Glimmer-1.5-30B-MLX-4bit`
- note: Catalog refresh: Muse Splash Q8_0, filtered helper models, updated model notes, reconciled 0.8.9 benchmarks

## 2026-12-23 · oMLX 0.8.9 (build `4515`)

- stack: macos `27.3.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- global settings: burst=`balanced` · chunked_prefill=`False` · max_conc=`4` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- default: `Qwen4-35B-A3B-oQ8e-mtp`
- models (9): `Inkling-2-Mini-oQ4e-mtp`, `Muse-Glimmer-1.5-30B-MLX-4bit`, `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`
- change: oMLX version upgrade
- note: oMLX 0.8.9 upgrade: quick throughput bench (default model baseline, accuracy deferred)

## 2026-12-22 · oMLX 0.8.8 (build `4426`)

- stack: macos `27.3.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- global settings: burst=`balanced` · chunked_prefill=`False` · max_conc=`4` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- default: `Qwen4-35B-A3B-oQ8e-mtp`
- models (9): `Inkling-2-Mini-oQ4e-mtp`, `Muse-Glimmer-1.5-30B-MLX-4bit`, `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`
- change: settings: memory.memory_guard_custom_ceiling_gb (90.0 -> 0.0)
- note: Reverted memory_guard_custom_ceiling_gb 90 -> 0 (previous setting; custom ceiling only applies in custom tier)

## 2026-12-22 · oMLX 0.8.8 (build `4426`)

- stack: macos `27.3.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- global settings: burst=`balanced` · chunked_prefill=`False` · max_conc=`4` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- default: `Qwen4-35B-A3B-oQ8e-mtp`
- models (9): `Inkling-2-Mini-oQ4e-mtp`, `Muse-Glimmer-1.5-30B-MLX-4bit`, `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`
- change: settings: scheduler.max_concurrent_requests (2 -> 4)
- note: oMLX 0.8.8: new Muse Glimmer 1.5 lmstudio-community checkpoint (17.0GB), A8 prefill on, max_concurrent_requests 4; outlier re-checks superseded

## 2026-12-22 · oMLX 0.8.8 (build `4426`)

- stack: macos `27.3.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- global settings: burst=`balanced` · chunked_prefill=`False` · max_conc=`2` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- default: `Qwen4-35B-A3B-oQ8e-mtp`
- models (9): `Inkling-2-Mini-oQ4e-mtp`, `Muse-Glimmer-1.5-30B-MLX-4bit`, `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`
- change: oMLX version upgrade; stack: macos (27.0.1 -> 27.3.1); settings: memory.memory_guard_custom_ceiling_gb (0.0 -> 90.0)
- note: oMLX 0.8.8 upgrade: full model throughput re-benchmark (accuracy deferred)

## 2026-12-21 · oMLX 0.8.7 (build `4352`)

- stack: macos `27.0.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- global settings: burst=`balanced` · chunked_prefill=`False` · max_conc=`2` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- default: `Qwen4-35B-A3B-oQ8e-mtp`
- models (9): `Inkling-2-Mini-oQ4e-mtp`, `Muse-Glimmer-1.5-30B-MLX-4bit`, `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`
- change: removed: `Qwen3.8-Flash-Next-oQ4h-mtp`
- note: Removed Flash-Next oQ4h: no gain over oQ4e, 10-18% slower, 128k blocked by prefill guard

## 2026-12-21 · oMLX 0.8.7 (build `4352`)

- stack: macos `27.0.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- global settings: burst=`balanced` · chunked_prefill=`False` · max_conc=`2` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- default: `Qwen4-35B-A3B-oQ8e-mtp`
- models (10): `Inkling-2-Mini-oQ4e-mtp`, `Muse-Glimmer-1.5-30B-MLX-4bit`, `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen3.8-Flash-Next-oQ4h-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`
- change: default changed -> `Qwen4-35B-A3B-oQ8e-mtp`
- note: Removed Flash-Next oQ4h: no gain over oQ4e, 10-18% slower, 128k blocked by prefill guard

## 2026-12-19 · oMLX 0.8.7 (build `4352`)

- stack: macos `27.0.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- global settings: burst=`balanced` · chunked_prefill=`False` · max_conc=`2` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- default: `Qwen3.8-27B-oQ8e-mtp`
- models (10): `Inkling-2-Mini-oQ4e-mtp`, `Muse-Glimmer-1.5-30B-MLX-4bit`, `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen3.8-Flash-Next-oQ4h-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`
- change: oMLX version upgrade; added: `Muse-Glimmer-1.5-30B-MLX-4bit`
- note: oMLX 0.8.7 upgrade: full model throughput re-benchmark (accuracy deferred)

## 2026-12-18 · oMLX 0.8.6 (build `4345`)

- stack: macos `27.0.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- global settings: burst=`balanced` · chunked_prefill=`False` · max_conc=`2` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- default: `Qwen3.8-27B-oQ8e-mtp`
- models (9): `Inkling-2-Mini-oQ4e-mtp`, `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen3.8-Flash-Next-oQ4h-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`
- change: added: `Qwen3.8-Flash-Next-oQ4h-mtp`
- note: Added Qwen3.8-Flash-Next-oQ4h-mtp and compared with oQ4e

## 2026-12-18 · oMLX 0.8.6 (build `4345`)

- stack: macos `27.0.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- global settings: burst=`balanced` · chunked_prefill=`False` · max_conc=`2` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- default: `Qwen3.8-27B-oQ8e-mtp`
- models (8): `Inkling-2-Mini-oQ4e-mtp`, `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`
- change: added: `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp`
- note: Added NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp to the oMLX 0.8.6 catalog

## 2026-12-18 · oMLX 0.8.6 (build `4345`)

- stack: macos `27.0.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- global settings: burst=`balanced` · chunked_prefill=`False` · max_conc=`2` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- default: `Qwen3.8-27B-oQ8e-mtp`
- models (7): `Inkling-2-Mini-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`
- change: removed: `Qwen4-35B-A3B-oQ4e-mtp`, `Qwen4-35B-A3B-oQ6e-mtp`
- note: Removed Qwen4-35B-A3B-oQ4e-mtp and Qwen4-35B-A3B-oQ6e-mtp (keeping oQ8e-mtp)

## 2026-12-18 · oMLX 0.8.6 (build `4345`)

- stack: macos `27.0.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- global settings: burst=`balanced` · chunked_prefill=`False` · max_conc=`2` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- default: `Qwen3.8-27B-oQ8e-mtp`
- models (9): `Inkling-2-Mini-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen4-35B-A3B-oQ4e-mtp`, `Qwen4-35B-A3B-oQ6e-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`
- change: oMLX version upgrade
- note: oMLX 0.8.6 upgrade: fresh snapshot and full re-benchmark

## 2026-12-18 · oMLX 0.8.5 (build `4100`)

- stack: macos `27.0.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- global settings: burst=`balanced` · chunked_prefill=`False` · max_conc=`2` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- default: `Qwen3.8-27B-oQ8e-mtp`
- models (9): `Inkling-2-Mini-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen4-35B-A3B-oQ4e-mtp`, `Qwen4-35B-A3B-oQ6e-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`
- note: Initial full baseline snapshot (oMLX 0.8.5, 11 LLM/VLM + 1 TTS)

