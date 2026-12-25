> 🌐 [English](../../models.md) · [한국어](../ko/models.md) · **日本語**

# 導入済みモデル一覧

**2026-12-23** 時点スナップショット · oMLX `0.8.9` · デフォルト: `Qwen4-35B-A3B-oQ8e-mtp`

> 役割や使用感メモは `model_notes.json`（`en`/`ko`/`ja`）を編集すると `track.sh` が自動で反映します。

| model | engine | quant | size GB | ctx | flags | role | note |
|---|---|---|---:|---:|---|---|---|
| `Inkling-2-Mini-UD-Q8_K_XL` | vlm | Q8_K_XL | 21.9 | 1010000 | no-MTP | compact / 1M-ctx | Unsloth UD-Q8_K_XL GGUFをSplash + Inkling-2-Mini DFlash2で実行。1M級コンテキスト(1,010,000)。128kベンチPP約4,733 / TG約150 tok/s、ピーク約24GB。0.8.9ディープ精度（thinking on）: KMMLU 64.4%（121/500 truncated）、GSM8K 97.7%、ARC 95.0%、HellaSwag 85.2%、TruthfulQA 77.7%、WinoGrande 86.0%。Q8のLCBは未再測定。 |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | vlm | oQ4e-mtp | 57.1 | 1M | MTP | moe-95b / long-ctx | Mistral 5 Nanoプレビュー（総95B/アクティブ6.7B）。1Mコンテキスト、重み約57GB、4k TG約130 tok/s。推論予算16384、reasoning effort high |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | vlm | oQ8e-mtp | 37.8 | 256k | MTP | moe-35b / speed-king | RAMに完全常駐（PLE-SSDなし）。全体最速のPP（4kで約9.3k）とTG（約215〜335 tok/s）。 |
| `Qwen3.8-27B-oQ8e-mtp` | vlm | oQ8e-mtp | 29.3 | 256k | MTP, A8 | dense-27b / A8 | A8プリフィルを有効にしたDense 27B（非A8版よりPP約11%高速）、256kコンテキスト。現在のoMLXデフォルトはQwen4-35B-A3B-oQ8e-mtpです。 |
| `Qwen3.8-Flash-Next-UD-IQ4_XS` | vlm | Q4_XS | 88.1 | 256k | no-MTP | flagship / long-ctx Splash | Splash + Unsloth UD-IQ4_XS GGUF + incoai Flash-Next DFlash2。256kコンテキスト。PLE n-gram表は既定でSSDストリーミング。128k PP約4,870 / TG約158、200k通過、ピーク約68GB。0.8.9ディープ精度: KMMLU 67.4%、GSM8K 94.0%、ARC 97.2%、HellaSwag 94.2%、TruthfulQA 94.3%、WinoGrande 88.2%。LCBは別途未再測定。 |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | vlm | oQ4e-mtp | 105.3 | 192k | MTP, PLE-SSD, A8 | flagship / heavy | 主力大型モデル。PLE-SSD強制オフロードにより105GBモデルを約75GBピークRAM・約130 TGで動作。0.8.8でアイドル状態のoMLX再起動後、64k/128kベンチ通過（PP約4909/5164、TG約130/102、ピーク77.5GB）、157,264トークンのゲートウェイチャットも通過（TTFT 30.7秒）。再起動前はプリフィルガードが128kを0.09GB差（86.30対86.21GB）で拒否した。 |
| `Qwen4-35B-A3B-oQ8e-mtp` | vlm | oQ8e-mtp | 60.7 | 1M | MTP, PLE-SSD, A8 | moe-35b / high-quant | PLE-SSDオフロード（ピーク約39.8GB）。最高精度のQwen4-35BだがoQ6e比でTG約12%低下 |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | vlm | oQ8e-mtp | 28.2 | 256k | MTP | fast-moe / general | PP約6.4k〜7.9kの高速プリフィルとMTP加速を備えた軽量汎用モデル。 |
| `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16` | audio_tts | bf16 | 3.8 | 128k | - | audio-tts | 音声TTSモデル。LLMスループット・精度ベンチマーク対象から自動除外 |
| `muse-glimmer-1.5-splash` | vlm | Q8_0 | 29.5 | 1M | no-MTP | general-vlm / 1M-ctx | Splashエンジン + Unsloth Muse-Glimmer-1.5-30B Q8_0 GGUF + Q8_0 mmproj + meta-models assistant DFlash2ドラフター。1Mコンテキスト。反復測定中央値: 1k PP/TG約1,894/109、4k約2,004/244、128k約1,538/75（長文反復では初期221 TGから大きく低下しばらつき大）、ピーク約34GB。0.8.9ディープ精度（thinking on）: KMMLU 83.0%（15/500 truncated）、GSM8K 98.3%、ARC 96.2%、HellaSwag 92.5%、TruthfulQA 94.7%、WinoGrande 96.2%。 |
