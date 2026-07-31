#!/usr/bin/env bash
# One-command setup. Run from inside the cloned repo:
#
#   bash setup.sh
#
# Creates your workspace, checks what is installed, and offers to install the
# Claude Code skill. Changes nothing outside this folder without asking.

set -uo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

b=$(printf '\033[1m'); g=$(printf '\033[32m'); r=$(printf '\033[31m')
y=$(printf '\033[33m'); n=$(printf '\033[0m')

echo
echo "${b}voiceprint setup${n}"
echo "─────────────────────────────────────────────"
echo

# 1. Workspace
mkdir -p recordings drafts voices
echo "${g}✓${n} workspace ready    recordings/  voices/  drafts/"

# 2. Python
if command -v python3 >/dev/null 2>&1; then
  echo "${g}✓${n} python3           $(python3 --version 2>&1 | cut -d' ' -f2)"
  PY=1
else
  echo "${r}✗${n} python3           not found. The checking tools need it."
  echo "                    Install from python.org, then re-run this."
  PY=0
fi

# 3. Transcription (optional — you can bring your own transcripts)
if command -v uvx >/dev/null 2>&1; then
  echo "${g}✓${n} uvx               local transcription available"
elif command -v uv >/dev/null 2>&1; then
  echo "${g}✓${n} uv                local transcription available"
else
  echo "${y}—${n} uv                not found (optional)"
  echo "                    Only needed for bin/transcribe.sh on Apple Silicon."
  echo "                    Any transcript you already have works fine: drop"
  echo "                    .txt files straight into voices/<yourname>/"
fi

# 4. The skill (asks first — it writes outside this folder)
SKILLDIR="$HOME/.claude/skills/voiceprint"
echo
if [ -d "$HOME/.claude/skills" ]; then
  if [ -d "$SKILLDIR" ]; then
    echo "${y}!${n} A voiceprint skill is already installed at:"
    echo "    $SKILLDIR"
    printf "  Overwrite it? [y/N] "
  else
    echo "  Install the Claude Code skill to $SKILLDIR ?"
    printf "  [y/N] "
  fi
  read -r ans
  if [ "${ans:-n}" = "y" ] || [ "${ans:-n}" = "Y" ]; then
    mkdir -p "$SKILLDIR" && cp skill/SKILL.md "$SKILLDIR/SKILL.md"
    echo "  ${g}✓${n} installed. Type /voiceprint in Claude Code."
  else
    echo "  skipped. You can still use prompts/PROMPT.md in any chat."
  fi
else
  echo "${y}—${n} Claude Code not detected."
  echo "                    Use prompts/PROMPT.md in ChatGPT, Claude or Gemini."
fi

# 5. Prove the tools work
echo
if [ "$PY" = "1" ]; then
  echo "${b}Checking the tools against the bundled example${n}"
  echo "─────────────────────────────────────────────"
  python3 bin/trace.py docs/example/article.md voices/example/transcript.txt \
    | sed -n '2,9p'
fi

cat <<EOF

${b}Next${n}
─────────────────────────────────────────────
  1. Record yourself talking. About 11 minutes per 1,500 words you want.
  2. Put the audio in recordings/ then run:
       bin/transcribe.sh yourname recordings/
     Or drop a transcript you already have into voices/yourname/
  3. In Claude Code type /voiceprint
     Or open prompts/PROMPT.md and paste it into any chat.
  4. Check the result:
       python3 bin/trace.py drafts/your-draft.md voices/yourname/your-transcript.txt

  It fails below 85% your own words. That is the point.

EOF
