> 🌐 [English](../../models.md) · [한국어](../ko/models.md) · **日本語**

# 導入済みモデル一覧

**2026-12-18** 時点スナップショット · oMLX `0.8.6` · デフォルト: `Qwen3.8-27B-oQ8e-mtp`

> 役割や使用感メモは `model_notes.json`（`en`/`ko`/`ja`）を編集すると `track.sh` が自動で反映します。

| model | engine | quant | size GB | ctx | flags | role | note |
|---|---|---|---:|---:|---|---|---|
| `Inkling-2-Mini-oQ4e-mtp` | vlm | oQ4e-mtp | 16.5 | 1M | MTP | compact / 1M-ctx | コンパクトな1Mコンテキストモデル（ピーク約20GB）。安定したコード生成速度（約127〜138 TG） |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | vlm | oQ8e-mtp | 37.8 | 256k | MTP | moe-35b / speed-king | RAM完全常駐（PLE-SSDなし）。全モデル中最速のPP（約8855）とTG（約215〜335） |
| `Qwen3.8-27B-oQ8e-mtp` | vlm | oQ8e-mtp | 29.3 | 256k | MTP, A8 | default / dense-27b | 現在のoMLXデフォルトDense 27B。A8プリフィルにより非A8版よりPPが約11%高速 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | vlm | oQ4e-mtp | 105.3 | 192k | MTP, PLE-SSD, A8 | flagship / heavy | 主力大型モデル。PLE-SSD強制オフロードにより105GBモデルを約75GBピークRAM・約130 TGで動作 |
| `Qwen4-35B-A3B-oQ4e-mtp` | vlm | oQ4e-mtp | 34.4 | 1M | MTP, PLE-SSD, A8 | moe-35b / fast-quant | PLE-SSDオフロード（ピーク約24.3GB）。最軽量のQwen4-35B構成で32k時に約255 TG |
| `Qwen4-35B-A3B-oQ6e-mtp` | vlm | oQ6e-mtp | 47.6 | 1M | MTP, PLE-SSD, A8 | moe-35b / sweet-spot | PLE-SSDオフロード（ピーク約32.4GB）。oQ4e並みの速度とoQ8e級のKMMLU/GSM8K精度を両立するスイートスポット |
| `Qwen4-35B-A3B-oQ8e-mtp` | vlm | oQ8e-mtp | 60.7 | 1M | MTP, PLE-SSD, A8 | moe-35b / high-quant | PLE-SSDオフロード（ピーク約39.8GB）。最高精度のQwen4-35BだがoQ6e比でTG約12%低下 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | vlm | oQ8e-mtp | 28.2 | 256k | MTP | fast-moe / general | 高速プリフィル（約6200 PP）と1k/32kでのMTP加速を備えた軽量汎用モデル |
| `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16` | audio_tts | bf16 | 3.8 | 128k | - | audio-tts | 音声TTSモデル。LLMスループット・精度ベンチマーク対象から自動除外 |
