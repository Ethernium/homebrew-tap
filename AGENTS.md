# AGENTS.md

Personal Homebrew tap (`ethernium/tap`) distributing casks and one formula for third-party/legacy software. Ruby files only; all quality gates run in GitHub Actions.

## AGENTS.md maintenance

After finishing ANY change to this project, check whether this file is still accurate (commands, layout, conventions) and update it in the same change if anything is stale.

## Layout

- `Casks/` — `aseprite.rb` (source-building), `cemu.rb`, `ryujinx.rb`, `ryujinx-canary.rb`, `wallux.rb`.
- `Formula/` — `bluebuild.rb`.
- README documents install (`brew install ethernium/tap/<formula>`).

## CI / how changes flow

Three workflows (`.github/workflows/`):
- `tests.yml` — `brew test-bot` on cask/formula changes.
- `publish.yml` — `brew pr-pull --tap=$GITHUB_REPOSITORY` on label/PR merge; deletes branch after.
- `livecheck.yml` — scheduled `brew livecheck` run, auto-bumps outdated casks/formulae and opens PRs.

Because publish uses `brew pr-pull`, land changes via short-lived PR branches, not direct commits to main (CI also runs on `staging` per workflow config).

## Conventions

- Conventional Commits (`fix(aseprite): …`, `feat: add …`, `chore: …`).
- Version bumps come from livecheck automation or manual edits; always update `version` + `sha256` (or `livecheck` stanza) together.
- Source-building casks (aseprite) generate icons/build artifacts during install — keep their `depends_on`/build blocks accurate.

## Gotchas

- `brew test-bot` must pass before merge; validate locally with `brew install --build-from-source` where applicable.
- Intel runners were dropped (macos-15-intel removed) — don't add arch-specific x86 paths assuming Intel CI.
- `ryujinx-canary` tracks a fast-moving upstream; prefer letting livecheck bump it.
- Local validation: `brew audit --strict --online ethernium/tap/<cask>` before pushing.
