# Git Flow — PlotProof

## Branches
- `main`: production only. Protected. Merge only from `release/*` or `hotfix/*`. Tag `vX.Y.Z` on every merge.
- `develop`: integration. All features merge here first. Must stay green in CI.
- `feature/<issue>-<short>`: e.g. `feature/12-offline-polygon`. Branch from `develop`, merge back via PR.
- `release/vX.Y.Z`: branch from `develop` when MVP is frozen. Only fixes, version bump, changelog. Merge to `main` + back to `develop`.
- `hotfix/<issue>`: branch from `main`, fix, merge to `main` + `develop`, tag patch version.

## Rules
1. Never commit directly to `main` or `develop`. Always a PR, 1 reviewer (solo = self-review + CI green).
2. Conventional Commits: `feat:`, `fix:`, `docs:`, `chore:`, `test:`, `refactor:`.
3. Small PRs: <300 lines, one feature, tests or a manual test note.
4. Every PR must update docs if behaviour changed, and run `./scripts/git-ingest.sh` if you need AI review.
5. Secrets never in git. Use `.env.local` (gitignored). Rotate any leaked key immediately.

## Release checklist (v0.1.0 MVP)
- [ ] develop green, offline polygon works, GFW check works, PDF exports
- [ ] 2 cooperative pilots tested in person
- [ ] CHANGELOG.md updated, version in package.json + api
- [ ] Tag v0.1.0, deploy web to Vercel, api to Render/Vercel
- [ ] Paddle test mode checkout works

## Commands
```bash
git checkout develop && git pull
git checkout -b feature/12-offline-polygon
# work, commit, push
git push -u origin feature/12-offline-polygon
# open PR to develop, merge, delete branch
git checkout develop && git pull && git branch -d feature/12-offline-polygon
```
