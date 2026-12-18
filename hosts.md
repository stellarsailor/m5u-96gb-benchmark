> 🌐 **English** · [한국어](docs/ko/hosts.md) · [日本語](docs/ja/hosts.md)

# Hosts

Hardware and software baseline for all benchmarks in this repository.

## `mac-studio` (primary inference host)

| Item | Spec |
|---|---|
| Machine | Mac Studio (Apple Silicon) |
| SoC | Apple M5 Ultra |
| CPU | 30 cores (10 Super + 20 Performance) |
| GPU | 64 cores, Metal 4 |
| Unified Memory | 96 GB (`103,079,215,104` bytes) |
| OS | macOS 27.0.1 (Build `26A434`) |
| Inference Server | oMLX (`127.0.0.1:8001`, behind a local gateway on `127.0.0.1:8000`) |
| Execution Isolation | Throughput benchmarks run via `gateway /v1/bench` (FIFO lock + resident eviction + idle settle); accuracy benchmarks use oMLX's internal unload-all queue |

### Bundled Runtime Stack (as of 2026-12-18)

| Component | Version |
|---|---|
| oMLX | `0.8.5` (build `4100`) |
| mlx | `0.32.5` |
| mlx-lm | `0.32.3.dev8+g0d4d3d04f` |
| mlx-vlm | `0.8.1` |
| transformers | `5.25.1` |

### Global oMLX Performance Settings (as of 2026-12-18, non-secret subset)

| Section | Key Settings |
|---|---|
| `server` | `burst_decode_mode=balanced`, `preserve_mid_system_cache=true`, `gpu_keep_warm_interval=0.5s` (idle window `300s`) |
| `memory` | `prefill_memory_guard=true`, `memory_guard_tier=aggressive`, `soft/hard=0.85/0.95`, `prefill_safe_zone_ratio=0.8` |
| `scheduler` | `max_concurrent_requests=2`, `chunked_prefill=false`, `prefill_priority=context`, `concurrent_priority=balanced`, `decode_fairness=true` |
| `cache` | `enabled=true`, `gdn_ssd_split_enabled=true` (`fp32`), `ssd_cache_max_size=auto`, `hot_cache_max_size=0`, `ane_compile_cache=false`, `initial_cache_blocks=256` |

> Runtime stack versions and non-secret global settings are auto-captured per snapshot in `history.jsonl` / `history.md`.
