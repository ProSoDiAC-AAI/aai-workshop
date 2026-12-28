#!/usr/bin/env bash
# NOTE: still 3B. The default model is now qwen2.5:7b: for offline use fetch its GGUF (split in 2 files) and adapt this script; not tested.
# Create the Ollama models from local GGUF files - no internet needed (e.g. from the USB kit).
set -euo pipefail
cd "$(cd "$(dirname "$0")/.." && pwd)/models"
ollama create qwen2.5:3b -f Modelfile.qwen
ollama create nomic-embed-text -f Modelfile.nomic
ollama list
