#!/bin/sh
# Copies the canonical PlatformDTC skill into this repo. The skill is written and
# served by PlatformDTC; never edit skills/platformdtc/SKILL.md here, run this instead.
set -eu
URL="https://platformdtc.com/skills/platformdtc/SKILL.md"
DEST="$(cd "$(dirname "$0")/.." && pwd)/skills/platformdtc/SKILL.md"
TMP="$(mktemp)"
trap 'rm -f "$TMP"' EXIT
curl -fsSL --retry 3 "$URL" -o "$TMP"
# Refuse anything that is not a skill (an error page, an empty body).
head -1 "$TMP" | grep -qx -- '---' || { echo "sync-skill: $URL has no frontmatter" >&2; exit 1; }
grep -q '^name: platformdtc$' "$TMP" || { echo "sync-skill: $URL has no 'name: platformdtc'" >&2; exit 1; }
grep -q '^description: ' "$TMP" || { echo "sync-skill: $URL has no description" >&2; exit 1; }
if cmp -s "$TMP" "$DEST"; then echo "sync-skill: up to date"; else cp "$TMP" "$DEST"; echo "sync-skill: updated $DEST"; fi
