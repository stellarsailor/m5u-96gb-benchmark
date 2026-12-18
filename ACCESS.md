# Mac Studio Access & Secrets Policy

Secret values themselves are never stored in this repo in any form. This document describes
how scripts connect to the inference host and consume credentials safely.

## 1. SSH (Mac Studio)

| Item | Convention |
|---|---|
| Host alias | Configured in local `~/.ssh/config` (override via `STUDIO_SSH`, default `mac-studio`) |
| Auth | OpenSSH publickey auth (key in macOS Keychain, never committed) |
| Connectivity check | `ssh -o BatchMode=yes "${STUDIO_SSH:-mac-studio}" hostname` |

Keep the real `~/.ssh/config` entry (host address, user, key path) local and never commit it.

## 2. oMLX Admin API Key

- Authoritative source: **`auth.api_key` inside `~/.omlx/settings.json` on the Mac Studio**.
- Never copy, print, or store the key in this repository.
- Scripts (`track.sh`, `bench.sh`, `accuracy.sh`) read `~/.omlx/settings.json` **inside the remote Studio process only**, pass the Bearer token directly to localhost (`127.0.0.1:8000` / `127.0.0.1:8001`), and return only non-secret JSON back over SSH.
- `track.sh` explicitly allowlists only non-secret performance sections (`server`, `memory`, `scheduler`, `cache`) when snapshotting global settings — never `auth`, `network`, or provider tokens.

## 3. Ports & Isolation

- **oMLX**: `127.0.0.1:8001` on the Studio (status, `/v1/models`, `/admin/api/models`, `/admin/api/bench/accuracy/...`).
- **Gateway**: `127.0.0.1:8000` on the Studio (`POST /v1/bench` provides exclusive FIFO locking, resident-model eviction before throughput benchmarks, and post-run idle settle).
- **Pre-commit check**: Ensure no API key string appears in `results.jsonl`, `history.jsonl`, or generated markdown files (`results/raw/` is gitignored as local-only archives).
