> 🌐 [English](../../models.md) · [한국어](../ko/models.md) · **日本語**

# 導入済みモデル一覧

**2026-12-22** 時点スナップショット · oMLX `0.8.8` · デフォルト: `Qwen4-35B-A3B-oQ8e-mtp`

> 役割や使用感メモは `model_notes.json`（`en`/`ko`/`ja`）を編集すると `track.sh` が自動で反映します。

| model | engine | quant | size GB | ctx | flags | role | note |
|---|---|---|---:|---:|---|---|---|
| `Inkling-2-Mini-oQ4e-mtp` | vlm | oQ4e-mtp | 16.5 | 1M | MTP | compact / 1M-ctx | コンパクトな1Mコンテキストモデル（ピーク約20GB）。安定したコード生成速度（約127〜138 TG） |
| `Muse-Glimmer-1.5-30B-MLX-4bit` | vlm | 4bit | 17.0 | 1M | no-MTP, A8 | general-vlm / 1M-ctx | Muse Glimmer 1.5 30B 4-bit（1Mコンテキスト、MTPなし、0.8.8でA8 prefill有効）。現在のチェックポイントlmstudio-community 17.0GBはkmmlu 86%、gsm8k 98%、PP約1.05〜1.11k、TG約41〜43で、旧mlx-community 19.1GBチェックポイント（0.8.7: PP約1.7k、TG約54〜58）より低速です（旧チェックポイントは履歴のみ保持）。 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | vlm | oQ4e-mtp | 57.1 | 1M | MTP | moe-95b / long-ctx | Mistral 5 Nanoプレビュー（総95B/アクティブ6.7B）。1Mコンテキスト、重み約57GB、4k TG約130 tok/s。推論予算16384、reasoning effort high |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | vlm | oQ8e-mtp | 37.8 | 256k | MTP | moe-35b / speed-king | RAM完全常駐（PLE-SSDなし）。全モデル中最速のPP（約8855）とTG（約215〜335） |
| `Qwen3.8-27B-oQ8e-mtp` | vlm | oQ8e-mtp | 29.3 | 256k | MTP, A8 | default / dense-27b | 現在のoMLXデフォルトDense 27B。A8プリフィルにより非A8版よりPPが約11%高速 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | vlm | oQ4e-mtp | 105.3 | 192k | MTP, PLE-SSD, A8 | flagship / heavy | 主力大型モデル。PLE-SSD強制オフロードにより105GBモデルを約75GBピークRAM・約130 TGで動作。0.8.8でアイドル状態のoMLX再起動後、64k/128kベンチ通過（PP約4909/5164、TG約130/102、ピーク77.5GB）、157,264トークンのゲートウェイチャットも通過（TTFT 30.7秒）。再起動前はプリフィルガードが128kを0.09GB差（86.30対86.21GB）で拒否した。 |
| `Qwen4-35B-A3B-oQ8e-mtp` | vlm | oQ8e-mtp | 60.7 | 1M | MTP, PLE-SSD, A8 | moe-35b / high-quant | PLE-SSDオフロード（ピーク約39.8GB）。最高精度のQwen4-35BだがoQ6e比でTG約12%低下 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | vlm | oQ8e-mtp | 28.2 | 256k | MTP | fast-moe / general | 高速プリフィル（約6200 PP）と1k/32kでのMTP加速を備えた軽量汎用モデル |
| `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16` | audio_tts | bf16 | 3.8 | 128k | - | audio-tts | 音声TTSモデル。LLMスループット・精度ベンチマーク対象から自動除外 |
