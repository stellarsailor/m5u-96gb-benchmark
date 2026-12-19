> 🌐 [English](../../../results/coding-comparison.md) · **한국어** · [日本語](../../ja/results/coding-comparison.md)

# 코딩 모델 평가 — oMLX 0.8.6

설치된 6개 모델의 코딩 능력 비교입니다. 2026-12-18/19, Mac Studio M5 Ultra 96GB + oMLX 0.8.6에서 측정했습니다.

모든 LiveCodeBench는 `livecodebench:100`, batch 8, deterministic(비사고 모드)로 실행했고 오염된 실행(`valid: false`)은 제외했습니다. 처리량은 가장 깨끗한 4k `code_python` 단일 요청 `PP / TG` tok/s 값입니다.

| 모델 | 양자화 | LiveCodeBench (100) | LCB 소요 | 4k PP / TG | 32k PP / TG | 128k PP / TG | 4k 피크 GB |
|---|---|---:|---:|---|---|---|---:|
| `Qwen3.8-Flash-Next-oQ4h-mtp` | oQ4h-mtp | **89.0%** (89/100) | 17.6분 | 3131.9 / 116.1 | 4166.2 / 125.5 | 차단됨 | 73.1 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | oQ4e-mtp | **87.0%** (87/100) | 26.4분 | 4666.6 / 129.7 | 4970.9 / 134.7 | 4723.5 / 164.4 | 57.8 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | oQ4e-mtp | **86.0%** (86/100) | 15.8분 | 3643.5 / 142.1 | 4981.6 / 143.9 | 5199.5 / 102.4 | 72.3 |
| `Qwen3.8-27B-oQ8e-mtp` | oQ8e-mtp | **85.0%** (85/100) | 28.2분 | 1980.1 / 68.5 | 1698.0 / 129.8 | - | 31.3 |
| `Inkling-2-Mini-oQ4e-mtp` | oQ4e-mtp | 73.0% (73/100) | 57.9분 | 3406.8 / 131.2 | 4257.4 / 138.0 | - | 19.7 |
| `Qwen4-35B-A3B-oQ8e-mtp` | oQ8e-mtp | 63.0% (63/100) | 5.7분 | 5168.1 / 163.5 | 7003.3 / 223.1 | - | 39.7 |

## 상위 4개 해석

상위 4개 모델은 85~89%로 4문항 차이 안에 모였습니다. 100문항 기준 95% 신뢰구간이 약 ±6~7%p라 순서는 통계적으로 구분되지 않습니다.

- **Flash-Next oQ4e**가 코딩 기본 추천입니다. 상위권 점수에 상위 4개 중 가장 빠르고(15.8분), 192k 컨텍스트와 A8 prefill을 씁니다.
- **NemoChonk oQ4e**는 장문 컨텍스트 대안입니다. 상위권 점수에 1M 컨텍스트, 가중치 약 57GB, 피크 RAM 약 58~59GB지만 코드 생성은 약 1.7배 오래 걸립니다.
- **Flash-Next oQ4h**는 이번 측정에서 oQ4e보다 3문항 앞섰지만, 기존 처리량 측정에서 10~18% 느리고 메모리가 더 크며 128k가 프리필 가드에 막힙니다. 기본값으로 추천하지 않습니다.
- **Qwen3.8-27B oQ8e**는 85%로 선전하지만 훨씬 느리고 컨텍스트가 256k로 제한됩니다.

하위 두 모델은 한 급 아래입니다. **Qwen4-35B-oQ8e**는 5.7분으로 매우 빠르지만 63%라 빠른 보조용이고, **Inkling-2-Mini-oQ4e**는 73%에 57.9분으로 느려 코딩용으로 추천하지 않습니다.

## 관련 리포트

- [latest.md](latest.md) · [accuracy.md](accuracy.md) · [by-model.md](by-model.md) · [diff.md](diff.md)
- [flash-next-oq4e-vs-oq4h.md](flash-next-oq4e-vs-oq4h.md) — oQ4e vs oQ4h 상세 비교

참고: LiveCodeBench는 샌드박스 실행 기반 코드 생성 평가이고, 저장소 수정·도구 사용 같은 에이전트 코딩은 아직 측정하지 않았습니다.
