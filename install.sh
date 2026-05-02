#!/usr/bin/env bash
# One-liner installer for facebook-inspirational-stories OpenClaw skill.
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/buffmaxx65/facebook-inspirational-stories-skill/main/install.sh | bash
#
# Optional env vars:
#   SKILL_DIR   — override target directory (default: ~/.openclaw/skills/facebook-inspirational-stories)
#   SCOPE       — "shared" (default, ~/.openclaw/skills) or "agent" (~/.agents/skills)

set -euo pipefail

REPO_URL="https://github.com/buffmaxx65/facebook-inspirational-stories-skill.git"
SKILL_NAME="facebook-inspirational-stories"
SCOPE="${SCOPE:-shared}"

if [[ -z "${SKILL_DIR:-}" ]]; then
  case "$SCOPE" in
    shared) SKILL_DIR="$HOME/.openclaw/skills/$SKILL_NAME" ;;
    agent)  SKILL_DIR="$HOME/.agents/skills/$SKILL_NAME" ;;
    *)
      echo "Unknown SCOPE='$SCOPE'. Use 'shared' or 'agent'." >&2
      exit 1
      ;;
  esac
fi

echo "==> Installing OpenClaw skill: $SKILL_NAME"
echo "==> Target: $SKILL_DIR"

if ! command -v git >/dev/null 2>&1; then
  echo "ERROR: git is not installed. Please install git first." >&2
  exit 1
fi

mkdir -p "$(dirname "$SKILL_DIR")"

if [[ -d "$SKILL_DIR/.git" ]]; then
  echo "==> Skill directory already exists. Pulling latest..."
  git -C "$SKILL_DIR" pull --ff-only
else
  if [[ -e "$SKILL_DIR" ]]; then
    echo "ERROR: $SKILL_DIR exists but is not a git repo. Aborting." >&2
    exit 1
  fi
  git clone --depth=1 "$REPO_URL" "$SKILL_DIR"
fi

echo
echo "==> Installation complete."
echo
echo "Next steps:"
echo "  1. Restart the OpenClaw gateway:"
echo "       openclaw gateway restart"
echo "  2. Verify the skill loaded:"
echo "       openclaw skills list | grep $SKILL_NAME"
echo "  3. Try it:"
echo "       openclaw agent --message \"Buatkan 5 ide konten Facebook untuk halaman kisah inspiratif minggu ini\""
echo
