
#!/bin/sh
set -eu

MODE="${AI_MODE:-auto}"
VRAM_GB=0
RAM_GB=0

# Detect NVIDIA GPU and VRAM
if command -v nvidia-smi >/dev/null 2>&1; then
    VRAM_MB=$(nvidia-smi --query-gpu=memory.total --format=csv,noheader,nounits 2>/dev/null | head -n 1 || echo 0)
    VRAM_GB=$(( ${VRAM_MB:-0} / 1024 ))
fi

# Detect system RAM
if [ -r /proc/meminfo ]; then
    RAM_MB=$(awk '/MemTotal/ {print int($2/1024)}' /proc/meminfo)
    RAM_GB=$((RAM_MB / 1024))
fi

if [ "$MODE" = "auto" ]; then
    if [ "$VRAM_GB" -ge 12 ]; then
        MODE="full"
    elif [ "$VRAM_GB" -ge 4 ] || [ "$RAM_GB" -ge 16 ]; then
        MODE="lite"
    else
        MODE="off"
    fi
fi

export AI_MODE="$MODE"

echo "Hardware detection:"
echo "GPU VRAM: ${VRAM_GB} GB"
echo "System RAM: ${RAM_GB} GB"
echo "Selected AI mode: ${AI_MODE}"

exec "$@"
