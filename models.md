> 🌐 **English** · [한국어](docs/ko/models.md) · [日本語](docs/ja/models.md)

# Installed Models

Snapshot as of **2026-12-23** · oMLX `0.8.9` · default: `Qwen4-35B-A3B-oQ8e-mtp`

> Edit qualitative roles/impressions in `model_notes.json` (`en`/`ko`/`ja`); `track.sh` merges them here automatically.

| model | engine | quant | size GB | ctx | flags | role | note |
|---|---|---|---:|---:|---|---|---|
| `Inkling-2-Mini-UD-Q8_K_XL` | vlm | Q8_K_XL | 21.9 | 1010000 | no-MTP | compact / 1M-ctx | Unsloth UD-Q8_K_XL GGUF served via Splash with Inkling-2-Mini DFlash2; 1M class context (1,010,000). 128k bench: PP ~4,733 / TG ~150 tok/s, peak ~24GB. Coding accuracy (old oQ4e LCB 73%) has not been re-run for Q8. |
| `NemoChonk-Nano-95B-A7B-Preview-oQ4e-mtp` | vlm | oQ4e-mtp | 57.1 | 1M | MTP | moe-95b / long-ctx | Mistral 5 Nano preview (95B total / 6.7B active); 1M context, ~57GB weights, 4k TG ~130 tok/s; thinking budget 16384, reasoning effort high |
| `Qwen3.6-35B-A3B-oQ8e-mtp` | vlm | oQ8e-mtp | 37.8 | 256k | MTP | moe-35b / speed-king | Fully RAM-resident (no PLE-SSD); fastest overall PP (~9.3k at 4k) and TG (~215-335 tok/s). |
| `Qwen3.8-27B-oQ8e-mtp` | vlm | oQ8e-mtp | 29.3 | 256k | MTP, A8 | dense-27b / A8 | Dense 27B with A8 prefill (~11% faster PP than non-A8 variant); 256k context. Current oMLX default is Qwen4-35B-A3B-oQ8e-mtp. |
| `Qwen3.8-Flash-Next-UD-IQ4_XS` | vlm | Q4_XS | 88.1 | 256k | no-MTP | flagship / long-ctx Splash | Unsloth UD-IQ4_XS GGUF + incoai Qwen3.8-Flash-Next DFlash2 served via Splash; 256k context. PLE n-gram table streamed from SSD by default. Measured 128k PP ~4,820 / TG ~146, 200k pass, peak ~68GB; deep accuracy not separately re-run from oQ4e. |
| `Qwen3.8-Flash-Next-oQ4e-mtp` | vlm | oQ4e-mtp | 105.3 | 192k | MTP, PLE-SSD, A8 | flagship / heavy | Primary large model; forced PLE-SSD offload keeps 105GB model at ~75GB peak RAM (~130 TG). 0.8.8 after idle oMLX restart: 64k/128k bench pass (PP ~4909/5164, TG ~130/102, peak 77.5GB) and a 157,264-token gateway chat passed (TTFT 30.7s); before restart the prefill guard rejected 128k by 0.09GB (86.30 vs 86.21GB limit). |
| `Qwen4-35B-A3B-oQ8e-mtp` | vlm | oQ8e-mtp | 60.7 | 1M | MTP, PLE-SSD, A8 | moe-35b / high-quant | PLE-SSD offload (~39.8GB peak); highest-precision Qwen4-35B, ~12% slower TG than oQ6e |
| `gemma-4-26B-A4B-it-oQ8e-mtp` | vlm | oQ8e-mtp | 28.2 | 256k | MTP | fast-moe / general | Fast prefill (~6.4k-7.9k PP) with MTP boost; strong lightweight general option. |
| `mlx-community--Qwen3-TTS-12Hz-1.7B-Base-bf16` | audio_tts | bf16 | 3.8 | 128k | - | audio-tts | Audio TTS model; excluded from LLM throughput/accuracy benchmarks |
| `muse-glimmer-1.5-splash` | vlm | Q8_0 | 29.5 | 1M | no-MTP | general-vlm / 1M-ctx | Splash engine with Unsloth Muse-Glimmer-1.5-30B Q8_0 GGUF + Q8_0 mmproj and meta-models assistant DFlash2 draft; 1M context. Measured 1k PP/TG ~1,892/109, 4k ~2,023/261, 128k ~1,533/221, peak ~34GB. Accuracy not yet re-measured for Q8_0. |
