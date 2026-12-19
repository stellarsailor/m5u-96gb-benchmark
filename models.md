> 🌐 **English** · [한국어](docs/ko/models.md) · [日本語](docs/ja/models.md)

# Installed Models

Snapshot as of **2026-12-19** · oMLX `0.8.7` · default: `Qwen3.8-27B-oQ8e-mtp`

> Edit qualitative roles/impressions in `model_notes.json` (`en`/`ko`/`ja`); `track.sh` merges them here automatically.

| model | engine | quant | size GB | ctx | flags | role | note |
|---|---|---|---:|---:|---|---|---|
| `Inkling-2-Mini-oQ4e-mtp` | vlm | oQ4e-mtp | 16.5 | 1M | MTP | compact / 1M-ctx | Compact 1M-context model (~20GB peak); solid code throughput (~127-138 TG) |
| `Muse-Glimmer-1.5-30B-MLX-4bit` | vlm | 4bit | 19.1 | 1M | no-MTP | - |  |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | vlm | oQ4e-mtp | 57.1 | 1M | MTP | moe-95b / long-ctx | Mistral 5 Nano preview (95B total / 6.7B active); 1M context, ~57GB weights, 4k TG ~130 tok/s; thinking budget 16384, reasoning effort high |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | vlm | oQ8e-mtp | 37.8 | 256k | MTP | moe-35b / speed-king | Fully RAM-resident (no PLE-SSD); fastest overall PP (~8855) and TG (~215-335) |
| `Qwen3.8-27B-oQ8e-mtp` | vlm | oQ8e-mtp | 29.3 | 256k | MTP, A8 | default / dense-27b | Current oMLX default dense 27B; A8 prefill gives ~11% faster PP than non-A8 variant |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | vlm | oQ4e-mtp | 105.3 | 192k | MTP, PLE-SSD, A8 | flagship / heavy | Primary large model; forced PLE-SSD offload keeps 105GB model at ~75GB peak RAM (~130 TG) |
| `Qwen3.8-Flash-Next-oQ4h-mtp` | vlm | oQ4h-mtp | 105.2 | 192k | MTP, PLE-SSD | flagship / heavy (oQh) | oQh v2 trellis variant of Flash-Next oQ4e; lower KL per model card but ~10-18% slower with no significant accuracy gain; 128k blocked by prefill memory guard |
| `Qwen4-35B-A3B-oQ8e-mtp` | vlm | oQ8e-mtp | 60.7 | 1M | MTP, PLE-SSD, A8 | moe-35b / high-quant | PLE-SSD offload (~39.8GB peak); highest-precision Qwen4-35B, ~12% slower TG than oQ6e |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | vlm | oQ8e-mtp | 28.2 | 256k | MTP | fast-moe / general | Fast prefill (~6200 PP) with MTP boost at 1k/32k; strong lightweight general option |
| `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16` | audio_tts | bf16 | 3.8 | 128k | - | audio-tts | Audio TTS model; excluded from LLM throughput/accuracy benchmarks |
