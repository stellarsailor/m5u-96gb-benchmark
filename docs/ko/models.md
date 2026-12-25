> 🌐 [English](../../models.md) · **한국어** · [日本語](../ja/models.md)

# 설치된 모델 목록

**2026-12-23** 기준 스냅샷 · oMLX `0.8.9` · 기본 모델: `Qwen4-35B-A3B-oQ8e-mtp`

> 역할 및 체감 메모는 `model_notes.json`(`en`/`ko`/`ja`)에서 편집하면 `track.sh`가 자동으로 병합합니다.

| model | engine | quant | size GB | ctx | flags | role | note |
|---|---|---|---:|---:|---|---|---|
| `Inkling-2-Mini-UD-Q8_K_XL` | vlm | Q8_K_XL | 21.9 | 1010000 | no-MTP | compact / 1M-ctx | Unsloth UD-Q8_K_XL GGUF를 Splash + Inkling-2-Mini DFlash2로 서빙; 1M급 컨텍스트(1,010,000). 128k 벤치 PP ~4,733 / TG ~150 tok/s, 피크 ~24GB. 0.8.9 딥 정확도(thinking on): KMMLU 64.4%(121/500 truncated), GSM8K 97.7%, ARC 95.0%, HellaSwag 85.2%, TruthfulQA 77.7%, WinoGrande 86.0%; Q8 LCB는 미재측정. |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | vlm | oQ4e-mtp | 57.1 | 1M | MTP | moe-95b / long-ctx | Mistral 5 Nano 프리뷰(95B 전체/6.7B 활성); 1M 컨텍스트, 가중치 ~57GB, 4k TG ~130 tok/s; 추론 예산 16384, reasoning effort high |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | vlm | oQ8e-mtp | 37.8 | 256k | MTP | moe-35b / speed-king | RAM에 완전 상주(PLE-SSD 미사용); 전체 최고 PP(4k 기준 ~9.3k)와 TG(~215~335 tok/s). |
| `Qwen3.8-27B-oQ8e-mtp` | vlm | oQ8e-mtp | 29.3 | 256k | MTP, A8 | dense-27b / A8 | A8 프리필을 켠 Dense 27B(비활성 변형 대비 PP 약 11% 빠름), 256k 컨텍스트. 현재 oMLX 기본 모델은 Qwen4-35B-A3B-oQ8e-mtp예요. |
| `Qwen3.8-Flash-Next-UD-IQ4_XS` | vlm | Q4_XS | 88.1 | 256k | no-MTP | flagship / long-ctx Splash | Splash + Unsloth UD-IQ4_XS GGUF + incoai Flash-Next DFlash2; 256k 컨텍스트. PLE n-gram 표는 기본 SSD 스트리밍. 128k PP ~4,870 / TG ~158, 200k 통과, 피크 ~68GB. 0.8.9 딥 정확도: KMMLU 67.4%, GSM8K 94.0%, ARC 97.2%, HellaSwag 94.2%, TruthfulQA 94.3%, WinoGrande 88.2%; LCB 별도 재측정은 안 함. |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | vlm | oQ4e-mtp | 105.3 | 192k | MTP, PLE-SSD, A8 | flagship / heavy | 주력 대형 모델; PLE-SSD 강제 오프로드로 105GB 모델을 ~75GB 피크 RAM에서 ~130 TG로 구동. 0.8.8에서 유휴 oMLX 재시작 후 64k/128k 벤치 통과(PP ~4909/5164, TG ~130/102, 피크 77.5GB), 157,264토큰 게이트웨이 채팅도 통과(TTFT 30.7초). 재시작 전에는 프리필 가드가 128k를 0.09GB 차이(86.30 vs 86.21GB)로 거절했음. |
| `Qwen4-35B-A3B-oQ8e-mtp` | vlm | oQ8e-mtp | 60.7 | 1M | MTP, PLE-SSD, A8 | moe-35b / high-quant | PLE-SSD 오프로드(~39.8GB 피크); 최고 정밀도 Qwen4-35B, oQ6e 대비 TG 약 12% 느림 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | vlm | oQ8e-mtp | 28.2 | 256k | MTP | fast-moe / general | PP ~6.4k~7.9k로 빠른 프리필과 MTP 가속; 가볍고 강력한 범용 모델. |
| `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16` | audio_tts | bf16 | 3.8 | 128k | - | audio-tts | 음성 TTS 모델; LLM 처리량·정확도 벤치마크 대상에서 자동 제외 |
| `muse-glimmer-1.5-splash` | vlm | Q8_0 | 29.5 | 1M | no-MTP | general-vlm / 1M-ctx | Splash 엔진 + Unsloth Muse-Glimmer-1.5-30B Q8_0 GGUF + Q8_0 mmproj + meta-models assistant DFlash2 드래프터; 1M 컨텍스트. 반복 측정 중앙값: 1k PP/TG ~1,894/109, 4k ~2,004/244, 128k ~1,538/75 (128k 장문 반복에서 초기 221 TG 대비 큰 편차), 피크 ~34GB. 0.8.9 딥 정확도(thinking on): KMMLU 83.0%(15/500 truncated), GSM8K 98.3%, ARC 96.2%, HellaSwag 92.5%, TruthfulQA 94.7%, WinoGrande 96.2%. |
