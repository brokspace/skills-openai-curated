#!/usr/bin/env bash
# Re-pulls the skills listed in UPSTREAM.json from the pinned upstream commit, verbatim, and checks that every
# skill folder still carries a permissive license (Apache-2.0, MIT or BSD). Needs curl, tar and jq.
# Usage: scripts/sync.sh            re-pull at the pinned commit (reproduces skills/ exactly)
#        scripts/sync.sh <sha>      move the pin to <sha>: re-review every LICENSE diff before you commit
# After the copy it applies patches/*.patch in order: the only changes Brokspace makes to the upstream files.
# Part of the Brokspace packaging (MIT, see LICENSE-BROKSPACE); the skills keep their upstream license.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
fail() { echo "error: $*" >&2; exit 1; }
meta="$root/UPSTREAM.json"
repo="$(jq -r .repository "$meta")"
slug="${repo#https://github.com/}"
commit="${1:-$(jq -r .commit "$meta")}"
path="$(jq -r .path "$meta")"
scope="$(jq -r '.license_scope // "skill"' "$meta")"
[[ "$commit" =~ ^[0-9a-f]{40}$ ]] || fail "pin a full commit SHA, not '$commit'"

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
curl -fsSL "https://codeload.github.com/$slug/tar.gz/$commit" | tar xz -C "$work" --strip-components=1

permissive() { head -c 4000 "$1" | grep -qE 'Apache License|Permission is hereby granted, free of charge|Redistribution and use in source and binary forms'; }

if [ "$scope" = repo ]; then
  permissive "$work/LICENSE" || fail "the upstream LICENSE is not Apache-2.0, MIT or BSD any more"
  cp "$work/LICENSE" "$root/LICENSE"
fi
for f in $(jq -r '.notices[]? // empty' "$meta"); do cp "$work/$f" "$root/$f"; done

rm -rf "$root/skills" && mkdir "$root/skills"
for skill in $(jq -r '.skills[]' "$meta"); do
  src="$work/$path/$skill"
  [ -f "$src/SKILL.md" ] || fail "$skill: no SKILL.md at $path/$skill"
  if [ "$scope" = skill ]; then
    lic="$(ls "$src"/LICENSE* 2>/dev/null | head -1)"
    [ -n "$lic" ] || fail "$skill: no LICENSE in the skill folder: drop it from UPSTREAM.json"
    permissive "$lic" || fail "$skill: its LICENSE is not Apache-2.0, MIT or BSD: drop it from UPSTREAM.json"
  fi
  cp -R "$src" "$root/skills/$skill"
done
for p in "$root"/patches/*.patch; do
  [ -e "$p" ] || continue
  patch -s -p1 -d "$root" < "$p" || fail "$(basename "$p") does not apply any more: refresh it"
done
if [ -n "${1:-}" ]; then
  jq --arg c "$commit" '.commit = $c' "$meta" > "$meta.tmp" && mv "$meta.tmp" "$meta"
fi
echo "synced $(jq -r '.skills | length' "$meta") skills from $slug@$commit"
