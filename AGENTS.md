# AGENTS.md

Operating guide for coding agents and contributors working in `brokspace/skills-openai-curated`: a community import of skills from
[openai/skills](https://github.com/openai/skills) as a shard. The skills are third-party content under Apache-2.0 AND MIT.

## Layout

```text
skills/              copies of the upstream skill folders, with their LICENSE files, plus patches/
patches/             the only changes to upstream files, applied by scripts/sync.sh (record each in README)
UPSTREAM.json        source repository, pinned commit, path, license and the list of skills
scripts/sync.sh      re-pulls skills/ from the pinned commit (or moves the pin)
scripts/check.sh     what CI runs (needs brok 0.37 or newer, curl and jq on PATH)
shard.json           manifest
```

## Rules

- Never edit anything under `skills/` by hand. Change `UPSTREAM.json` or `patches/` and run `scripts/sync.sh`; fix content upstream where you can.
- Never remove or change a LICENSE or NOTICE file, and keep the README section "Upstream, license and credits" accurate.
- Add a skill only when its folder carries an Apache-2.0, MIT or BSD license at the pinned commit. No vendor terms,
  no NonCommercial or NoDerivatives licenses, nothing without a license.

## Git workflow

Every change reaches `main` through `staging`, the default branch. Branch from staging, use Conventional
Commits with a `Co-Authored-By:` trailer naming the agent, run `scripts/check.sh`, open the pull request
against staging with the template filled in and turn on auto-merge. Never push to `staging` or `main`, open or
merge pull requests into `main`, or merge with `--admin`. Never weaken or skip a check.
