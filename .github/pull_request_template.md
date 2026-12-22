## What and why

Closes #<issue-number>

<!-- What does this change and which problem does it solve? A pull request from a fork needs a linked, approved issue (see CONTRIBUTING.md). -->

## Evidence it works

<!-- `scripts/check.sh`, and for a sync: the upstream commit and any LICENSE diff. -->

## Checklist

- [ ] The linked issue is approved (`ready-for-agent`, `ready-for-human`, `help wanted` or `good first issue`) and this change stays within [SCOPE.md](https://github.com/brokspace/brok/blob/main/SCOPE.md)
- [ ] Targets `staging`; the title follows Conventional Commits (`chore(sync): ...`)
- [ ] `scripts/check.sh` passes
- [ ] User-visible changes are in `CHANGELOG.md` (Unreleased) and the README
- [ ] Written with a coding agent? Its commits carry a `Co-Authored-By:` trailer, and a human read the diff
