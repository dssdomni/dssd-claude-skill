#!/usr/bin/env bash
# session-health.sh — Cross-platform hardware detection for dssd_claude_skill
# Output: key=value pairs, one per line (parseable by skill runtime)
# Supports: macOS, Linux, WSL

set -uo pipefail

# ── OS Detection ──────────────────────────────────────────────────────────────
OS="unknown"
if [[ "$(uname)" == "Darwin" ]]; then
    OS="macos"
elif grep -qi microsoft /proc/version 2>/dev/null; then
    OS="wsl"
elif [[ "$(uname)" == "Linux" ]]; then
    OS="linux"
fi

# ── RAM (total + available), in MB ───────────────────────────────────────────
RAM_TOTAL_MB=0
RAM_AVAIL_MB=0

if [[ "$OS" == "macos" ]]; then
    # sysctl gives total physical memory in bytes
    RAM_TOTAL_MB=$(( $(sysctl -n hw.memsize 2>/dev/null || echo 0) / 1024 / 1024 ))

    # vm_stat gives page counts; page size is typically 4096 bytes
    PAGE_SIZE=$(sysctl -n hw.pagesize 2>/dev/null || echo 4096)
    VM_STAT=$(vm_stat 2>/dev/null || true)

    pages_free=$(awk '/^Pages free:/ {gsub(/\./, "", $3); print $3}' <<< "$VM_STAT")
    pages_inactive=$(awk '/^Pages inactive:/ {gsub(/\./, "", $3); print $3}' <<< "$VM_STAT")
    pages_speculative=$(awk '/^Pages speculative:/ {gsub(/\./, "", $3); print $3}' <<< "$VM_STAT")

    pages_free=${pages_free:-0}
    pages_inactive=${pages_inactive:-0}
    pages_speculative=${pages_speculative:-0}

    avail_pages=$(( pages_free + pages_inactive + pages_speculative ))
    RAM_AVAIL_MB=$(( avail_pages * PAGE_SIZE / 1024 / 1024 ))

elif [[ "$OS" == "linux" ]] || [[ "$OS" == "wsl" ]]; then
    RAM_TOTAL_MB=$(awk '/^MemTotal:/ {printf "%d", $2/1024}' /proc/meminfo 2>/dev/null || echo 0)
    RAM_AVAIL_MB=$(awk '/^MemAvailable:/ {printf "%d", $2/1024}' /proc/meminfo 2>/dev/null || echo 0)
fi

# ── CPU Cores (physical) ─────────────────────────────────────────────────────
CPU_CORES=1

if [[ "$OS" == "macos" ]]; then
    CPU_CORES=$(sysctl -n hw.physicalcpu 2>/dev/null || echo 1)
elif [[ "$OS" == "linux" ]] || [[ "$OS" == "wsl" ]]; then
    # Count unique physical IDs; fall back to nproc
    phys=$(grep "^physical id" /proc/cpuinfo 2>/dev/null | sort -u | wc -l || echo 0)
    cores_per=$(grep "^cpu cores" /proc/cpuinfo 2>/dev/null | head -1 | awk '{print $4}' || echo 0)
    if (( phys > 0 && cores_per > 0 )); then
        CPU_CORES=$(( phys * cores_per ))
    else
        CPU_CORES=$(nproc 2>/dev/null || echo 1)
    fi
fi

# ── Disk Free (root partition, GB) ───────────────────────────────────────────
DISK_FREE_GB=0
DISK_FREE_GB=$(df -Pk / 2>/dev/null | awk 'NR==2 {printf "%d", $4/1024/1024}' || echo 0)

# ── Swap Usage (%) ───────────────────────────────────────────────────────────
SWAP_USED_PCT=0

if [[ "$OS" == "macos" ]]; then
    # sysctl vm.swapusage: "total = X.XXM  used = Y.YYM  free = Z.ZZM"
    SWAP_LINE=$(sysctl -n vm.swapusage 2>/dev/null || true)
    if [[ -n "$SWAP_LINE" ]]; then
        swap_total=$(echo "$SWAP_LINE" | grep -oE 'total = [0-9.]+' | awk '{print $3}')
        swap_used=$(echo "$SWAP_LINE"  | grep -oE 'used = [0-9.]+'  | awk '{print $3}')
        if [[ -n "$swap_total" && "$swap_total" != "0.00" ]]; then
            SWAP_USED_PCT=$(awk "BEGIN {printf \"%d\", ($swap_used/$swap_total)*100}")
        fi
    fi
elif [[ "$OS" == "linux" ]] || [[ "$OS" == "wsl" ]]; then
    swap_total=$(awk '/^SwapTotal:/ {print $2}' /proc/meminfo 2>/dev/null || echo 0)
    swap_free=$(awk '/^SwapFree:/ {print $2}'  /proc/meminfo 2>/dev/null || echo 0)
    if (( swap_total > 0 )); then
        SWAP_USED_PCT=$(( (swap_total - swap_free) * 100 / swap_total ))
    fi
fi

# ── Battery ───────────────────────────────────────────────────────────────────
BATTERY_PCT="N/A"
POWER_SOURCE="N/A"

if [[ "$OS" == "macos" ]]; then
    PMSET=$(pmset -g batt 2>/dev/null || true)
    if [[ -n "$PMSET" ]]; then
        BATTERY_PCT=$(echo "$PMSET" | grep -oE '[0-9]+%' | head -1 | tr -d '%' || echo "N/A")
        if echo "$PMSET" | grep -q "AC Power"; then
            POWER_SOURCE="AC"
        elif echo "$PMSET" | grep -q "Battery Power"; then
            POWER_SOURCE="Battery"
        fi
    fi
elif [[ "$OS" == "linux" ]] || [[ "$OS" == "wsl" ]]; then
    BAT_DIR="/sys/class/power_supply"
    for entry in "$BAT_DIR"/BAT* "$BAT_DIR"/battery*; do
        [[ -f "$entry/capacity" ]] || continue
        BATTERY_PCT=$(cat "$entry/capacity" 2>/dev/null || echo "N/A")
        status=$(cat "$entry/status" 2>/dev/null || echo "")
        if [[ "$status" == "Discharging" ]]; then
            POWER_SOURCE="Battery"
        else
            POWER_SOURCE="AC"
        fi
        break
    done
fi

# ── Hardware Class ────────────────────────────────────────────────────────────
# Based on total RAM: legacy ≤8GB, standard 8-16GB, power 16+GB
HW_CLASS="legacy"
if (( RAM_TOTAL_MB > 16384 )); then
    HW_CLASS="power"
elif (( RAM_TOTAL_MB > 8192 )); then
    HW_CLASS="standard"
fi

# ── Max Recommended Parallel Agents (by available RAM) ───────────────────────
MAX_AGENTS=0
AGENT_NOTE="CRITICAL: insufficient RAM"

if (( RAM_AVAIL_MB >= 3000 )); then
    MAX_AGENTS=3
    AGENT_NOTE="up to 3 parallel agents"
elif (( RAM_AVAIL_MB >= 1500 )); then
    MAX_AGENTS=2
    AGENT_NOTE="1-2 agents, sequential preferred"
elif (( RAM_AVAIL_MB >= 800 )); then
    MAX_AGENTS=1
    AGENT_NOTE="1 agent only"
fi

# ── Disk Alerts ───────────────────────────────────────────────────────────────
DISK_ALERT="OK"
if (( DISK_FREE_GB < 1 )); then
    DISK_ALERT="CRITICAL"
elif (( DISK_FREE_GB < 3 )); then
    DISK_ALERT="WARNING"
fi

# ── Output ────────────────────────────────────────────────────────────────────
cat <<EOF
os=$OS
ram_total_mb=$RAM_TOTAL_MB
ram_avail_mb=$RAM_AVAIL_MB
cpu_cores=$CPU_CORES
disk_free_gb=$DISK_FREE_GB
swap_used_pct=$SWAP_USED_PCT
battery_pct=$BATTERY_PCT
power_source=$POWER_SOURCE
hw_class=$HW_CLASS
max_agents=$MAX_AGENTS
agent_note=$AGENT_NOTE
disk_alert=$DISK_ALERT
EOF
