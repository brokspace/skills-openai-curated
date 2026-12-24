# skills-openai-curated

Security, CI, code review and deploy skills from the curated set in OpenAI's public skills repository, packaged for [Brokspace](https://github.com/brokspace/brok).

> **Third-party source.** Community import from [openai/skills](https://github.com/openai/skills), not an official Brokspace skill and not affiliated
> with or endorsed by the upstream authors. The skills keep their original license: **Apache-2.0 AND MIT**.

This is a **skill shard**: Markdown, references and the upstream helper scripts. brok runs nothing on install, it
asks for no permissions and sends nothing.

| Skill | What it does (upstream description) | License |
|---|---|---|
| `/cloudflare-deploy` | Deploy applications and infrastructure to Cloudflare using Workers, Pages, and related platform services. Use when the user asks to deploy,... | Apache-2.0 (`LICENSE.txt`) |
| `/gh-address-comments` | Help address review/issue comments on the open GitHub PR for the current branch using gh CLI; verify gh auth first and prompt the user to au... | Apache-2.0 (`LICENSE.txt`) |
| `/gh-fix-ci` | Use when a user asks to debug or fix failing GitHub PR checks that run in GitHub Actions; use `gh` to inspect checks and logs, summarize fai... | Apache-2.0 (`LICENSE.txt`) |
| `/jupyter-notebook` | Use when the user asks to create, scaffold, or edit Jupyter notebooks (`.ipynb`) for experiments, explorations, or tutorials; prefer the bun... | Apache-2.0 (`LICENSE.txt`) |
| `/linear` | Manage issues, projects & team workflows in Linear. Use when the user wants to read, create or updates tickets in Linear.... | Apache-2.0 (`LICENSE.txt`) |
| `/netlify-deploy` | Deploy web projects to Netlify using the Netlify CLI (`npx netlify`). Use when the user asks to deploy, host, publish, or link a site/repo o... | Apache-2.0 (`LICENSE.txt`) |
| `/playwright` | Use when the task requires automating a real browser from the terminal (navigation, form filling, snapshots, screenshots, data extraction, U... | Apache-2.0 (`LICENSE.txt`) |
| `/render-deploy` | Deploy applications to Render by analyzing codebases, generating render.yaml Blueprints, and providing Dashboard deeplinks. Use when the use... | Apache-2.0 (`LICENSE.txt`) |
| `/security-best-practices` | Perform language and framework specific security best-practice reviews and suggest improvements. Trigger only when the user explicitly reque... | Apache-2.0 (`LICENSE.txt`) |
| `/security-ownership-map` | Analyze git repositories to build a security ownership topology (people-to-file), compute bus factor and sensitive-code ownership, and expor... | Apache-2.0 (`LICENSE.txt`) |
| `/security-threat-model` | Repository-grounded threat modeling that enumerates trust boundaries, assets, attacker capabilities, abuse paths, and mitigations, and write... | Apache-2.0 (`LICENSE.txt`) |
| `/sentry` | Use when the user asks to inspect Sentry issues or events, summarize recent production errors, or pull basic Sentry health data via the Sent... | Apache-2.0 (`LICENSE.txt`) |
| `/vercel-deploy` | Deploy applications and websites to Vercel. Use when the user requests deployment actions like deploy my app, deploy and give me the link, p... | MIT (`LICENSE.txt`) |

## Install

Needs brok 0.37 or newer. In your workspace:

```sh
brok shard install https://github.com/brokspace/skills-openai-curated
brok skill export          # makes the skills available to your coding agent
```

Some skills call tools of their own (Python, Node, a CLI); each SKILL.md says which.

## Upstream, license and credits

| | |
|---|---|
| Source | [openai/skills](https://github.com/openai/skills), path `skills/.curated/` |
| Pinned commit | [`49f948faa9258a0c61caceaf225e179651397431`](https://github.com/openai/skills/tree/49f948faa9258a0c61caceaf225e179651397431/skills/.curated) |
| License | Apache-2.0 AND MIT, shipped unmodified: each skill folder keeps its own upstream `LICENSE.txt` (and `NOTICE.txt` where there is one); [`LICENSE`](LICENSE) at the root is a copy of the upstream Apache-2.0 text |
| Copyright | OpenAI and the skill authors; vercel-deploy Copyright (c) 2026 Vercel (MIT); playwright includes material Copyright (c) Microsoft Corporation |
| Authors | The upstream authors and contributors of [openai/skills](https://github.com/openai/skills/graphs/contributors). All credit for the skills is theirs. |
| Changes | Modified by Brokspace (Apache-2.0 section 4(b)): the frontmatter `description` of `skills/security-ownership-map/SKILL.md`, `skills/security-threat-model/SKILL.md` is shortened to brok's 400-character limit, keeping its meaning and trigger words; the exact diff is [`patches/0001-shorten-skill-descriptions.patch`](patches/0001-shorten-skill-descriptions.patch). Everything else in the skill folders is a byte-for-byte copy of the pinned commit; `scripts/check.sh` fails if they drift. Brokspace adds only the packaging: `shard.json`, `UPSTREAM.json`, this README, `scripts/` and `.github/`, under the MIT license in [`LICENSE-BROKSPACE`](LICENSE-BROKSPACE). |

Names such as Anthropic, Claude, OpenAI, Codex, Google and Gemini are trademarks of their owners and are used here
only to say where the skills come from.

Left out of this shard on purpose:

- `figma*` (8 skills): Figma Developer Terms, not an open source license. Not redistributable.
- `notion-*` (4 skills): excluded by maintainer decision (brokspace/hub#214). At this commit their folders carry an MIT license from Notion Labs, Inc.; re-review before adding them.
- `chatgpt-apps`, `openai-docs`, `migrate-to-codex`, `speech`, `transcribe`, `hatch-pet`: tied to OpenAI products or APIs.
- `aspnet-core`, `winui-app`, `cli-creator`, `define-goal`, `screenshot`, `pdf`, `playwright-interactive`, `yeet`: licensed fine (Apache-2.0) but outside this shard's focus; candidates for a later version.

## Update from upstream

```sh
scripts/sync.sh                 # re-pull at the pinned commit (must change nothing)
scripts/sync.sh <new-commit-sha> # move the pin; fails if a skill lost its LICENSE or it is no longer Apache-2.0, MIT or BSD
git diff -- '*LICENSE*' '*NOTICE*'  # a person reviews every license and notice change before the pull request
scripts/check.sh
```

Then bump `version` in `shard.json`, note the new commit in `CHANGELOG.md` and open the pull request against
`staging`. The skills list lives in `UPSTREAM.json`: add a skill only after checking its folder's license at the
new commit.

## Release

A `v<version>` tag on `main` builds `skills-openai-curated-<version>.tar.gz` with an attestation (see
`.github/workflows/release.yml`); `hub-evidence.yml` then records the checker's result on the Shard Hub.
