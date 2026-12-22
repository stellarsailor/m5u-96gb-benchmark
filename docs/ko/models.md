> 🌐 [English](../../models.md) · **한국어** · [日本語](../ja/models.md)

# 설치된 모델 목록

**2026-12-22** 기준 스냅샷 · oMLX `0.8.8` · 기본 모델: `Qwen4-35B-A3B-oQ8e-mtp`

> 역할 및 체감 메모는 `model_notes.json`(`en`/`ko`/`ja`)에서 편집하면 `track.sh`가 자동으로 병합합니다.

| model | engine | quant | size GB | ctx | flags | role | note |
|---|---|---|---:|---:|---|---|---|
| `Inkling-2-Mini-oQ4e-mtp` | vlm | oQ4e-mtp | 16.5 | 1M | MTP | compact / 1M-ctx | 컴팩트 1M 컨텍스트 모델(~20GB 피크); 준수한 코드 처리량(~127~138 TG) |
| `Muse-Glimmer-1.5-30B-MLX-4bit` | vlm | 4bit | 17.0 | 1M | no-MTP, A8 | general-vlm / 1M-ctx | Muse Glimmer 1.5 30B 4-bit(1M 컨텍스트, MTP 없음, 0.8.8에서 A8 프리필 켬). 현재 체크포인트 lmstudio-community 17.0GB는 kmmlu 86%, gsm8k 98%, PP ~1.05~1.11k, TG ~41~43으로 옛 mlx-community 19.1GB 체크포인트(0.8.7: PP ~1.7k, TG ~54~58)보다 느려요(옛 체크포인트는 이력으로만 유지). |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | vlm | oQ4e-mtp | 57.1 | 1M | MTP | moe-95b / long-ctx | Mistral 5 Nano 프리뷰(95B 전체/6.7B 활성); 1M 컨텍스트, 가중치 ~57GB, 4k TG ~130 tok/s; 추론 예산 16384, reasoning effort high |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | vlm | oQ8e-mtp | 37.8 | 256k | MTP | moe-35b / speed-king | RAM 완전 상주(PLE-SSD 미사용); 전체 모델 중 최고 PP(~8855) 및 TG(~215~335) |
| `Qwen3.8-27B-oQ8e-mtp` | vlm | oQ8e-mtp | 29.3 | 256k | MTP, A8 | default / dense-27b | 현재 oMLX 기본 Dense 27B 모델; A8 프리필로 비활성 변형 대비 PP 약 11% 향상 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | vlm | oQ4e-mtp | 105.3 | 192k | MTP, PLE-SSD, A8 | flagship / heavy | 주력 대형 모델; PLE-SSD 강제 오프로드로 105GB 모델을 ~75GB 피크 RAM에서 ~130 TG로 구동. 0.8.8에서 유휴 oMLX 재시작 후 64k/128k 벤치 통과(PP ~4909/5164, TG ~130/102, 피크 77.5GB), 157,264토큰 게이트웨이 채팅도 통과(TTFT 30.7초). 재시작 전에는 프리필 가드가 128k를 0.09GB 차이(86.30 vs 86.21GB)로 거절했음. |
| `Qwen4-35B-A3B-oQ8e-mtp` | vlm | oQ8e-mtp | 60.7 | 1M | MTP, PLE-SSD, A8 | moe-35b / high-quant | PLE-SSD 오프로드(~39.8GB 피크); 최고 정밀도 Qwen4-35B, oQ6e 대비 TG 약 12% 느림 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | vlm | oQ8e-mtp | 28.2 | 256k | MTP | fast-moe / general | 빠른 프리필(~6200 PP)과 1k/32k MTP 가속; 가볍고 빠른 범용 모델 |
| `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16` | audio_tts | bf16 | 3.8 | 128k | - | audio-tts | 음성 TTS 모델; LLM 처리량·정확도 벤치마크 대상에서 자동 제외 |
