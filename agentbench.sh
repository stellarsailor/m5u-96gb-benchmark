#!/usr/bin/env bash
# usage:
#   ./agentbench.sh --target local|cloud [--model <id>] [--tasks N] [--samples N]
#                   [--concurrent N] [--effort high] [--job-name NAME] [--dry-run]
#                   [--setup-timeout-mult N]
#
# Runs Terminal-Bench (terminal-bench/terminal-bench) through Harbor with the
# OpenCode harness in a Docker sandbox.
#   local : oMLX gateway on the Mac Studio over Tailscale (OpenAI-compatible)
#   cloud : OpenCode Go (deepseek-v4.1-flash by default)
# API keys are read at runtime and passed only to the Harbor process; never stored here.
set -euo pipefail
cd "$(dirname "$0")"

HOST="${STUDIO_SSH:-mac-studio}"
TARGET=""
MODEL=""
TASKS=1
SAMPLES=1
CONCURRENT=""
JOB_NAME=""
EFFORT="high"
DRY_RUN=""
SETUP_MULT="3"

usage() {
  cat <<'USAGE'
usage:
  ./agentbench.sh --target local|cloud [--model <id>] [--tasks N] [--samples N]
                  [--concurrent N] [--effort high] [--job-name NAME] [--dry-run]
                  [--setup-timeout-mult N]

Defaults: --tasks 1 --samples 1, concurrent 1 for local and 4 for cloud.
Agent setup timeout is scaled x3 by default (npm install of OpenCode is slow in Docker).
Model names without a provider prefix get the openai/ prefix (Harbor slug parsing).
Results are written to jobs/ (gitignored); browse with: harbor view -o jobs
USAGE
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target) TARGET="${2:?missing value for --target}"; shift 2 ;;
    --model) MODEL="${2:?missing value for --model}"; shift 2 ;;
    --tasks) TASKS="${2:?missing value for --tasks}"; shift 2 ;;
    --samples) SAMPLES="${2:?missing value for --samples}"; shift 2 ;;
    --concurrent) CONCURRENT="${2:?missing value for --concurrent}"; shift 2 ;;
    --effort) EFFORT="${2:?missing value for --effort}"; shift 2 ;;
    --setup-timeout-mult) SETUP_MULT="${2:?missing value for --setup-timeout-mult}"; shift 2 ;;
    --job-name) JOB_NAME="${2:?missing value for --job-name}"; shift 2 ;;
    --dry-run) DRY_RUN="true"; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "unknown argument: $1" >&2; usage; exit 1 ;;
  esac
done

if [[ -z "$TARGET" ]]; then
  echo "error: --target is required" >&2
  usage
  exit 1
fi

case "$TARGET" in
  local)
    MODEL="${MODEL:-Qwen3.8-Flash-Next-oQ4e-mtp}"
    STUDIO_HOST=$(ssh -G "$HOST" | awk '/^hostname /{print $2}')
    BASE_URL="${OMLX_BASE_URL:-http://${STUDIO_HOST}:8000/v1}"
    KEY_NAME="OMLX_API_KEY"
    CONCURRENT="${CONCURRENT:-1}"
    export OMLX_API_KEY
    OMLX_API_KEY=$(ssh -o BatchMode=yes "$HOST" 'python3 -c "import json,os;print(json.load(open(os.path.expanduser(\"~/.omlx/settings.json\")))[\"auth\"][\"api_key\"])"')
    ;;
  cloud)
    MODEL="${MODEL:-deepseek-v4.1-flash}"
    BASE_URL="https://opencode.ai/inference/go/openai/v1"
    KEY_NAME="OPENCODE_GO_API_KEY"
    CONCURRENT="${CONCURRENT:-4}"
    export OPENCODE_GO_API_KEY
    OPENCODE_GO_API_KEY=$(python3 -c "import json,os;print(json.load(open(os.path.expanduser('~/.pi/agent/auth.json')))['opencode-go']['key'])")
    ;;
  *)
    echo "error: --target must be local or cloud" >&2
    exit 1
    ;;
esac

[[ "$MODEL" == */* ]] || MODEL="openai/$MODEL"

EXTRA=()
if [[ -n "$JOB_NAME" ]]; then EXTRA+=(--job-name "$JOB_NAME"); fi
if [[ -n "$DRY_RUN" ]]; then EXTRA+=(--dry-run); fi

echo "agentbench: $TARGET | opencode + $MODEL | tasks=$TASKS samples=$SAMPLES concurrent=$CONCURRENT effort=$EFFORT" >&2

exec harbor run \
  -d terminal-bench/terminal-bench \
  -a opencode \
  -m "$MODEL" \
  --base-url "$BASE_URL" \
  --api-key-name "$KEY_NAME" \
  --effort "$EFFORT" \
  --agent-setup-timeout-multiplier "$SETUP_MULT" \
  -n "$CONCURRENT" \
  -k "$SAMPLES" \
  -l "$TASKS" \
  -o jobs \
  ${EXTRA[@]+"${EXTRA[@]}"}

