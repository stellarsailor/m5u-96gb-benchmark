> 🌐 [English](../../models.md) · **한국어** · [日本語](../ja/models.md)

# 설치된 모델 목록

**2026-12-19** 기준 스냅샷 · oMLX `0.8.7` · 기본 모델: `Qwen3.8-27B-oQ8e-mtp`

> 역할 및 체감 메모는 `model_notes.json`(`en`/`ko`/`ja`)에서 편집하면 `track.sh`가 자동으로 병합합니다.

| model | engine | quant | size GB | ctx | flags | role | note |
|---|---|---|---:|---:|---|---|---|
| `Inkling-2-Mini-oQ4e-mtp` | vlm | oQ4e-mtp | 16.5 | 1M | MTP | compact / 1M-ctx | 컴팩트 1M 컨텍스트 모델(~20GB 피크); 준수한 코드 처리량(~127~138 TG) |
| `Muse-Glimmer-1.5-30B-MLX-4bit` | vlm | 4bit | 19.1 | 1M | no-MTP | - |  |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | vlm | oQ4e-mtp | 57.1 | 1M | MTP | moe-95b / long-ctx | Mistral 5 Nano 프리뷰(95B 전체/6.7B 활성); 1M 컨텍스트, 가중치 ~57GB, 4k TG ~130 tok/s; 추론 예산 16384, reasoning effort high |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | vlm | oQ8e-mtp | 37.8 | 256k | MTP | moe-35b / speed-king | RAM 완전 상주(PLE-SSD 미사용); 전체 모델 중 최고 PP(~8855) 및 TG(~215~335) |
| `Qwen3.8-27B-oQ8e-mtp` | vlm | oQ8e-mtp | 29.3 | 256k | MTP, A8 | default / dense-27b | 현재 oMLX 기본 Dense 27B 모델; A8 프리필로 비활성 변형 대비 PP 약 11% 향상 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | vlm | oQ4e-mtp | 105.3 | 192k | MTP, PLE-SSD, A8 | flagship / heavy | 주력 대형 모델; PLE-SSD 강제 오프로드로 105GB 모델을 ~75GB 피크 RAM에서 ~130 TG로 구동 |
| `Qwen3.8-Flash-Next-oQ4h-mtp` | vlm | oQ4h-mtp | 105.2 | 192k | MTP, PLE-SSD | flagship / heavy (oQh) | Flash-Next oQ4e의 oQh v2 trellis 변형; 모델 카드상 KL은 약간 낮지만 벤치마크에서 10~18% 느리고 정확도 유의미한 향상 없음; 128k는 프리필 메모리 가드에 막힘 |
| `Qwen4-35B-A3B-oQ8e-mtp` | vlm | oQ8e-mtp | 60.7 | 1M | MTP, PLE-SSD, A8 | moe-35b / high-quant | PLE-SSD 오프로드(~39.8GB 피크); 최고 정밀도 Qwen4-35B, oQ6e 대비 TG 약 12% 느림 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | vlm | oQ8e-mtp | 28.2 | 256k | MTP | fast-moe / general | 빠른 프리필(~6200 PP)과 1k/32k MTP 가속; 가볍고 빠른 범용 모델 |
| `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16` | audio_tts | bf16 | 3.8 | 128k | - | audio-tts | 음성 TTS 모델; LLM 처리량·정확도 벤치마크 대상에서 자동 제외 |
