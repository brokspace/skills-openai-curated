#!/usr/bin/env bash
# What CI checks: the skills match the pinned upstream commit, each carries its license, and brok installs them.
# Needs brok, curl, tar and jq on PATH. Part of the Brokspace packaging (MIT, see LICENSE-BROKSPACE).
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
fail() { echo "error: $*" >&2; exit 1; }
name="$(jq -r .name "$root/shard.json")"
scope="$(jq -r '.license_scope // "skill"' "$root/UPSTREAM.json")"
[[ "$(jq -r .commit "$root/UPSTREAM.json")" =~ ^[0-9a-f]{40}$ ]] || fail "UPSTREAM.json must pin a full commit SHA"
[ -f "$root/LICENSE" ] || fail "no LICENSE"

listed="$(jq -r '.skills[]' "$root/UPSTREAM.json" | sort)"
present="$(cd "$root/skills" && ls -1 | sort)"
[ "$listed" = "$present" ] || fail "skills/ does not match the list in UPSTREAM.json"
for dir in "$root"/skills/*/; do
  skill="$(basename "$dir")"
  head="$(sed -n '2,/^---$/p' "$dir/SKILL.md")"
  [ "$(sed -n 's/^name: *//p' <<<"$head" | tr -d "\"'")" = "$skill" ] || fail "$skill: the frontmatter name must match the folder"
  grep -q '^description: .' <<<"$head" || fail "$skill: no description"
  desc="$(sed -n 's/^description: *//p' <<<"$head")"
  [ "$(jq -r 'length' <<<"$desc" 2>/dev/null || echo 0)" -le 400 ] || fail "$skill: the description is over 400 characters (brok's limit)"
  [ "$scope" = repo ] || ls "$dir"/LICENSE* >/dev/null 2>&1 || fail "$skill: no LICENSE in the skill folder"
done

# The skills are a copy of upstream plus patches/: a fresh pull at the pinned commit must give the same tree.
copy="$(mktemp -d)"
work="$(mktemp -d)"
trap 'rm -rf "$copy" "$work"' EXIT
cp -R "$root/scripts" "$root/UPSTREAM.json" "$copy/"
[ ! -d "$root/patches" ] || cp -R "$root/patches" "$copy/"
"$copy/scripts/sync.sh" >/dev/null
diff -r "$root/skills" "$copy/skills" >/dev/null || fail "skills/ differs from upstream at the pinned commit: run scripts/sync.sh"

export BROK_CONFIG_DIR="$work/config" BROK_MODELS_DIR="$work/models" NO_COLOR=1
mkdir "$work/workspace" && cd "$work/workspace"
brok init --yes --isolated --skip-model --no-agent --no-llm --no-integrations >/dev/null
brok shard install "$root" --yes >/dev/null
skills="$(brok skill list)"
for dir in "$root"/skills/*/; do
  grep -q "$(basename "$dir") .*shard:$name" <<<"$skills" || fail "brok does not list $(basename "$dir")"
done
echo "ok"
