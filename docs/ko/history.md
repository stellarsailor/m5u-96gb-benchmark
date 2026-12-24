> 🌐 [English](../../history.md) · **한국어** · [日本語](../ja/history.md)

# 로컬 모델 사용 히스토리

## 2026-12-23 · oMLX 0.8.9 (build `4515`)

- 런타임 스택: macos `27.3.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- 전역 설정: burst=`balanced` · chunked_prefill=`False` · max_conc=`4` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- 기본 모델: `Qwen4-35B-A3B-oQ8e-mtp`
- 설치 모델 (10): `Inkling-2-Mini-UD-Q8_K_XL`, `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-UD-IQ4_XS`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`, `muse-glimmer-1.5-splash`
- 변경 사항: 추가: `Inkling-2-Mini-UD-Q8_K_XL`, `Qwen3.8-Flash-Next-UD-IQ4_XS`, `muse-glimmer-1.5-splash`; 제거: `Inkling-2-Mini-oQ4e-mtp`, `Muse-Glimmer-1.5-30B-MLX-4bit`
- 메모: Catalog refresh: Muse Splash Q8_0, filtered helper models, updated model notes, reconciled 0.8.9 benchmarks

## 2026-12-23 · oMLX 0.8.9 (build `4515`)

- 런타임 스택: macos `27.3.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- 전역 설정: burst=`balanced` · chunked_prefill=`False` · max_conc=`4` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- 기본 모델: `Qwen4-35B-A3B-oQ8e-mtp`
- 설치 모델 (9): `Inkling-2-Mini-oQ4e-mtp`, `Muse-Glimmer-1.5-30B-MLX-4bit`, `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`
- 변경 사항: oMLX 버전 업그레이드
- 메모: oMLX 0.8.9 upgrade: quick throughput bench (default model baseline, accuracy deferred)

## 2026-12-22 · oMLX 0.8.8 (build `4426`)

- 런타임 스택: macos `27.3.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- 전역 설정: burst=`balanced` · chunked_prefill=`False` · max_conc=`4` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- 기본 모델: `Qwen4-35B-A3B-oQ8e-mtp`
- 설치 모델 (9): `Inkling-2-Mini-oQ4e-mtp`, `Muse-Glimmer-1.5-30B-MLX-4bit`, `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`
- 변경 사항: settings: memory.memory_guard_custom_ceiling_gb (90.0 -> 0.0)
- 메모: Reverted memory_guard_custom_ceiling_gb 90 -> 0 (previous setting; custom ceiling only applies in custom tier)

## 2026-12-22 · oMLX 0.8.8 (build `4426`)

- 런타임 스택: macos `27.3.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- 전역 설정: burst=`balanced` · chunked_prefill=`False` · max_conc=`4` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- 기본 모델: `Qwen4-35B-A3B-oQ8e-mtp`
- 설치 모델 (9): `Inkling-2-Mini-oQ4e-mtp`, `Muse-Glimmer-1.5-30B-MLX-4bit`, `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`
- 변경 사항: settings: scheduler.max_concurrent_requests (2 -> 4)
- 메모: oMLX 0.8.8: new Muse Glimmer 1.5 lmstudio-community checkpoint (17.0GB), A8 prefill on, max_concurrent_requests 4; outlier re-checks superseded

## 2026-12-22 · oMLX 0.8.8 (build `4426`)

- 런타임 스택: macos `27.3.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- 전역 설정: burst=`balanced` · chunked_prefill=`False` · max_conc=`2` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- 기본 모델: `Qwen4-35B-A3B-oQ8e-mtp`
- 설치 모델 (9): `Inkling-2-Mini-oQ4e-mtp`, `Muse-Glimmer-1.5-30B-MLX-4bit`, `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`
- 변경 사항: oMLX 버전 업그레이드; stack: macos (27.0.1 -> 27.3.1); settings: memory.memory_guard_custom_ceiling_gb (0.0 -> 90.0)
- 메모: oMLX 0.8.8 upgrade: full model throughput re-benchmark (accuracy deferred)

## 2026-12-21 · oMLX 0.8.7 (build `4352`)

- 런타임 스택: macos `27.0.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- 전역 설정: burst=`balanced` · chunked_prefill=`False` · max_conc=`2` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- 기본 모델: `Qwen4-35B-A3B-oQ8e-mtp`
- 설치 모델 (9): `Inkling-2-Mini-oQ4e-mtp`, `Muse-Glimmer-1.5-30B-MLX-4bit`, `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`
- 변경 사항: 제거: `Qwen3.8-Flash-Next-oQ4h-mtp`
- 메모: Removed Flash-Next oQ4h: no gain over oQ4e, 10-18% slower, 128k blocked by prefill guard

## 2026-12-21 · oMLX 0.8.7 (build `4352`)

- 런타임 스택: macos `27.0.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- 전역 설정: burst=`balanced` · chunked_prefill=`False` · max_conc=`2` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- 기본 모델: `Qwen4-35B-A3B-oQ8e-mtp`
- 설치 모델 (10): `Inkling-2-Mini-oQ4e-mtp`, `Muse-Glimmer-1.5-30B-MLX-4bit`, `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen3.8-Flash-Next-oQ4h-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`
- 변경 사항: 기본 모델 변경 -> `Qwen4-35B-A3B-oQ8e-mtp`
- 메모: Removed Flash-Next oQ4h: no gain over oQ4e, 10-18% slower, 128k blocked by prefill guard

## 2026-12-19 · oMLX 0.8.7 (build `4352`)

- 런타임 스택: macos `27.0.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- 전역 설정: burst=`balanced` · chunked_prefill=`False` · max_conc=`2` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- 기본 모델: `Qwen3.8-27B-oQ8e-mtp`
- 설치 모델 (10): `Inkling-2-Mini-oQ4e-mtp`, `Muse-Glimmer-1.5-30B-MLX-4bit`, `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen3.8-Flash-Next-oQ4h-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`
- 변경 사항: oMLX 버전 업그레이드; 추가: `Muse-Glimmer-1.5-30B-MLX-4bit`
- 메모: oMLX 0.8.7 upgrade: full model throughput re-benchmark (accuracy deferred)

## 2026-12-18 · oMLX 0.8.6 (build `4345`)

- 런타임 스택: macos `27.0.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- 전역 설정: burst=`balanced` · chunked_prefill=`False` · max_conc=`2` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- 기본 모델: `Qwen3.8-27B-oQ8e-mtp`
- 설치 모델 (9): `Inkling-2-Mini-oQ4e-mtp`, `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen3.8-Flash-Next-oQ4h-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`
- 변경 사항: 추가: `Qwen3.8-Flash-Next-oQ4h-mtp`
- 메모: Added Qwen3.8-Flash-Next-oQ4h-mtp and compared with oQ4e

## 2026-12-18 · oMLX 0.8.6 (build `4345`)

- 런타임 스택: macos `27.0.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- 전역 설정: burst=`balanced` · chunked_prefill=`False` · max_conc=`2` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- 기본 모델: `Qwen3.8-27B-oQ8e-mtp`
- 설치 모델 (8): `Inkling-2-Mini-oQ4e-mtp`, `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`
- 변경 사항: 추가: `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp`
- 메모: Added NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp to the oMLX 0.8.6 catalog

## 2026-12-18 · oMLX 0.8.6 (build `4345`)

- 런타임 스택: macos `27.0.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- 전역 설정: burst=`balanced` · chunked_prefill=`False` · max_conc=`2` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- 기본 모델: `Qwen3.8-27B-oQ8e-mtp`
- 설치 모델 (7): `Inkling-2-Mini-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`
- 변경 사항: 제거: `Qwen4-35B-A3B-oQ4e-mtp`, `Qwen4-35B-A3B-oQ6e-mtp`
- 메모: Removed Qwen4-35B-A3B-oQ4e-mtp and Qwen4-35B-A3B-oQ6e-mtp (keeping oQ8e-mtp)

## 2026-12-18 · oMLX 0.8.6 (build `4345`)

- 런타임 스택: macos `27.0.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- 전역 설정: burst=`balanced` · chunked_prefill=`False` · max_conc=`2` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- 기본 모델: `Qwen3.8-27B-oQ8e-mtp`
- 설치 모델 (9): `Inkling-2-Mini-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen4-35B-A3B-oQ4e-mtp`, `Qwen4-35B-A3B-oQ6e-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`
- 변경 사항: oMLX 버전 업그레이드
- 메모: oMLX 0.8.6 upgrade: fresh snapshot and full re-benchmark

## 2026-12-18 · oMLX 0.8.5 (build `4100`)

- 런타임 스택: macos `27.0.1` · mlx `0.32.5` · mlx_lm `0.32.3.dev8+g0d4d3d04f` · mlx_vlm `0.8.1`
- 전역 설정: burst=`balanced` · chunked_prefill=`False` · max_conc=`2` · mem_guard=`aggressive` (0.85/0.95) · gdn_ssd_split=`True` (fp32)
- 기본 모델: `Qwen3.8-27B-oQ8e-mtp`
- 설치 모델 (9): `Inkling-2-Mini-oQ4e-mtp`, `Qwen3.6-35B-A3B-oQ8e-mtp`, `Qwen3.8-27B-oQ8e-mtp`, `Qwen3.8-Flash-Next-oQ4e-mtp`, `Qwen4-35B-A3B-oQ4e-mtp`, `Qwen4-35B-A3B-oQ6e-mtp`, `Qwen4-35B-A3B-oQ8e-mtp`, `gemma-4-26B-A4B-it-oQ8e-mtp`, `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16`
- 메모: Initial full baseline snapshot (oMLX 0.8.5, 11 LLM/VLM + 1 TTS)

