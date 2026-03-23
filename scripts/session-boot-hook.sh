#!/usr/bin/env bash
# dssd_claude_skill session boot hook
# Called on SessionStart. Enforces Phase 0: lock, progress, config read.

set -uo pipefail

LOCK_FILE="/tmp/.dssd_session_lock"
PROGRESS_FILE="/tmp/.dssd_session_progress"
LOCAL_MD="$HOME/.claude/dssd_claude_skill.local.md"

# 1. Write session lock
echo "$(date '+%Y-%m-%d %H:%M:%S') PID=$$ skill=dssd_claude_skill" > "$LOCK_FILE"

# 2. Initialize session progress
echo "# Session Progress — $(date '+%Y-%m-%d %H:%M')" > "$PROGRESS_FILE"

# 3. Read .local.md config (extract YAML frontmatter)
PROFILE="pro_20"
TZ_VAL="UTC"
LANG_VAL="en"
TRUST="T2"
if [[ -f "$LOCAL_MD" ]]; then
    PROFILE=$(awk '/^subscription:/{print $2}' "$LOCAL_MD" 2>/dev/null || echo "pro_20")
    TZ_VAL=$(awk '/^timezone:/{print $2}' "$LOCAL_MD" 2>/dev/null || echo "UTC")
    LANG_VAL=$(awk '/^language:/{print $2}' "$LOCAL_MD" 2>/dev/null || echo "en")
    TRUST=$(awk '/^trust_mode:/{print $2}' "$LOCAL_MD" 2>/dev/null || echo "T2")
fi

# 4. Output config (Claude sees this as hook output via hookSpecificOutput)
cat <<EOF
{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"[dssd_claude_skill] Phase 0 auto-config:\n- session_lock: WRITTEN\n- session_progress: INITIALIZED\n- subscription: ${PROFILE}\n- trust_mode: ${TRUST}\n- timezone: ${TZ_VAL}\n- language: ${LANG_VAL}\n\nPhase 0 remaining (do manually):\n1. Run session-health.sh\n2. Read STATE.md\n3. Detect project type + user level\n4. Check deadline\n5. Apply trust mode ${TRUST} rules"}}
EOF
