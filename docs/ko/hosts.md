> 🌐 [English](../../hosts.md) · **한국어** · [日本語](../ja/hosts.md)

# 호스트 사양 (Hosts)

이 저장소의 모든 벤치마크 측정 기준이 되는 하드웨어 및 소프트웨어 환경입니다.

## `mac-studio` (주 추론 호스트)

| 항목 | 사양 |
|---|---|
| 머신 | Mac Studio (Apple Silicon) |
| SoC | Apple M5 Ultra |
| CPU | 30코어 (10 Super + 20 Performance) |
| GPU | 64코어, Metal 4 |
| 통합 메모리 | 96 GB (`103,079,215,104` bytes) |
| OS | macOS 27.0.1 (Build `26A434`) |
| 추론 서버 | oMLX (`127.0.0.1:8001`, 앞단에 로컬 게이트웨이 `127.0.0.1:8000`) |
| 실행 격리 | 처리량 벤치는 `gateway /v1/bench` 경유(FIFO 잠금 + 상주 모델 정리 + 유휴 안정화), 정확도 벤치는 oMLX 내장 전체 언로드 큐 사용 |

### 번들 런타임 스택 (2026-12-18 기준)

| 구성 요소 | 버전 |
|---|---|
| oMLX | `0.8.5` (build `4100`) |
| mlx | `0.32.5` |
| mlx-lm | `0.32.3.dev8+g0d4d3d04f` |
| mlx-vlm | `0.8.1` |
| transformers | `5.25.1` |

### oMLX 전역 성능 설정 (2026-12-18 기준, 비비밀 항목)

| 섹션 | 주요 설정 |
|---|---|
| `server` | `burst_decode_mode=balanced`, `preserve_mid_system_cache=true`, `gpu_keep_warm_interval=0.5s` (유휴 윈도우 `300s`) |
| `memory` | `prefill_memory_guard=true`, `memory_guard_tier=aggressive`, `soft/hard=0.85/0.95`, `prefill_safe_zone_ratio=0.8` |
| `scheduler` | `max_concurrent_requests=2`, `chunked_prefill=false`, `prefill_priority=context`, `concurrent_priority=balanced`, `decode_fairness=true` |
| `cache` | `enabled=true`, `gdn_ssd_split_enabled=true` (`fp32`), `ssd_cache_max_size=auto`, `hot_cache_max_size=0`, `ane_compile_cache=false`, `initial_cache_blocks=256` |

> 런타임 스택 버전과 비비밀 전역 설정은 스냅샷마다 `history.jsonl` / [history.md](history.md)에 자동 기록됩니다.
