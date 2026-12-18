> 🌐 [English](../../hosts.md) · [한국어](../ko/hosts.md) · **日本語**

# ホスト仕様 (Hosts)

本リポジトリの全ベンチマーク測定の基準となるハードウェアおよびソフトウェア構成です。

## `mac-studio`（メイン推論ホスト）

| 項目 | 仕様 |
|---|---|
| マシン | Mac Studio (Apple Silicon) |
| SoC | Apple M5 Ultra |
| CPU | 30コア（10 Super + 20 Performance） |
| GPU | 64コア、Metal 4 |
| ユニファイドメモリ | 96 GB（`103,079,215,104` bytes） |
| OS | macOS 27.0.1（Build `26A434`） |
| 推論サーバー | oMLX（`127.0.0.1:8001`、前面にローカルゲートウェイ `127.0.0.1:8000`） |
| 実行分離 | スループット測定は `gateway /v1/bench` 経由（排他FIFO＋常駐モデル解放＋アイドル待機）、精度測定はoMLX内蔵の全アンロードキューを使用 |

### バンドル・ランタイムスタック（2026-12-18 時点）

| コンポーネント | バージョン |
|---|---|
| oMLX | `0.8.5`（build `4100`） |
| mlx | `0.32.5` |
| mlx-lm | `0.32.3.dev8+g0d4d3d04f` |
| mlx-vlm | `0.8.1` |
| transformers | `5.25.1` |

### oMLX グローバル性能設定（2026-12-18 時点、非機密項目）

| セクション | 主な設定 |
|---|---|
| `server` | `burst_decode_mode=balanced`, `preserve_mid_system_cache=true`, `gpu_keep_warm_interval=0.5s`（アイドルウィンドウ `300s`） |
| `memory` | `prefill_memory_guard=true`, `memory_guard_tier=aggressive`, `soft/hard=0.85/0.95`, `prefill_safe_zone_ratio=0.8` |
| `scheduler` | `max_concurrent_requests=2`, `chunked_prefill=false`, `prefill_priority=context`, `concurrent_priority=balanced`, `decode_fairness=true` |
| `cache` | `enabled=true`, `gdn_ssd_split_enabled=true` (`fp32`), `ssd_cache_max_size=auto`, `hot_cache_max_size=0`, `ane_compile_cache=false`, `initial_cache_blocks=256` |

> ランタイムスタックおよび非機密グローバル設定は、スナップショットごとに `history.jsonl` / [history.md](history.md) へ自動記録されます。
