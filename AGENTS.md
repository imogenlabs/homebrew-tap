# AGENTS.md: homebrew-tap

The Homebrew tap of Imogen Labs: `brew install imogenlabs/tap/<formula>`. Ruby formulae in
`Formula/`: `keen` (Atlassian CLI and MCP server), `eightly-agent` (Docker agent for
Eight.ly OS) and `ebs-agent` (agent of the Eight.ly backup server). They install release
binaries from GitHub. Nothing in this file is secret.

## Commands

There is no build or test suite. Formulae are checked with Homebrew itself; the update
workflows run these after tapping this checkout (`brew tap imogenlabs/tap <checkout>`):

```bash
brew install imogenlabs/tap/<formula>
brew test imogenlabs/tap/<formula>
brew audit --strict --online imogenlabs/tap/<formula>
```

Commit a formula change before testing it: tapping a checkout clones it, so only committed
changes are tested. When a change keeps the same version, use `brew reinstall` instead of
`brew install`, or the old installation is what gets tested.

Run them on a machine where Homebrew is allowed, before saying a formula change works, and
paste the real output. Where it is not allowed, say "could not check", not "works".

## Rules

- `Formula/keen.rb` and `Formula/ebs-agent.rb` are rewritten by daily workflows
  (`.github/workflows/update-keen.yml`, `update-ebs-agent.yml`, scripts in
  `.github/scripts/`). Do not hand-edit a version, URL or checksum in them; change the
  script instead. Each workflow installs, tests and audits the formula before it pushes
  to `main`.
- `Formula/eightly-agent.rb` has no workflow: when a new agent release is out, update its
  version, URLs and checksums together, from the release's published files.
- Every download URL has a matching `sha256`. Never guess a checksum.
- Never commit Python cache files (`__pycache__/` is ignored).
- Keep the README table in step with the formulae in `Formula/`.

## Branches and pull requests

- One change per branch and pull request, against `main`: `type/KEY-short-slug`, title
  `type: KEY imperative subject`. The update workflows push to `main` directly.
- No `Co-Authored-By` lines. Never push to `main` without the owner's yes.

## Forbidden outright

- Any recursive force delete, in any spelling.
- `git stash`, or any git command that throws away uncommitted work.

## Read when

| When you are about to...                | Read                                    |
|-----------------------------------------|-----------------------------------------|
| Change how keen's formula updates       | .github/scripts/update-keen.py          |
| Change how ebs-agent's formula updates  | .github/scripts/update-ebs-agent.py     |
| Change what the README lists            | README.md                               |
