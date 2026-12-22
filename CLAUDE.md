# RallyPal

Zepp OS app (watch and phone page) that keeps score in six racket sports. The app is the root of this repo; where each part is in `README.md`, the state and log in `docs/STATUS.md`, every decision in `docs/dogovor.md`. This repo is public.

## Checks

- `bash scripts/check.sh` after a change (seconds). `bash scripts/check.sh --full` also draws every screen in every language on 7 watch sizes (a few minutes); CI runs it on every PR.
- `.claude/skills/verify/SKILL.md` says how to see a change working.
- Run the checks for what you changed, once, and `--full` once at the end. Don't benchmark, compare old and new, or re-run checks that passed unless Pavle asks. For a bug that is hard to reproduce, or a risky change such as payments or stored history, check as much as you need to.
- The simulator is not a watch. `zeus` does not run in the cloud, so only Pavle can try a build, on a T-Rex 3 Pro. Say what still has to be tried on the watch or phone.

## What the code doesn't show

- The store version (1.0.0: 17 languages, free matches, payment) is on `claude/rallypal-release` until that branch is merged. If `shared/licence.js` is missing here, start from that branch.
- The Cloudflare worker `rallypal-trial` is live and every installed copy asks it about the free matches, so a deploy reaches all users at once. Deploy only when Pavle asks.
- `KPAY_TEST` in `shared/licence.js` has to be false outside a purchase test, because true unlocks the app without a payment. `check.sh` fails while it is true.
- zeus packs every file outside dot folders into the store package, `docs/` and `arhiva/` too, so development files go in `.dev/` and store builds are made from a clean copy (`.dev/tools/build-copy.sh` on the release branch).
- Users type their own Strava and Intervals.icu keys on the phone. No key or password belongs in the repo.

## Working with Pavle

- Write to Pavle in Serbian (Latin script), short. The app and the store page start from English.
- When the product, a price or the look is open, show the options, then a preview picture, and build the one Pavle picks. Small wording and layout details are yours to decide.
- Do what was asked. If you notice other work worth doing, list it at the end and leave it alone.
- Commands for Pavle's Mac are one copy-paste line with the `cd` in it. Everything there is under `~/Claude/Zepp/RallyPal/` (the clone in `repo/`); older docs show paths from before the move.
- Submit in the Zepp console is Pavle's click, never yours.
- Add each finished change at the top of the log in `docs/STATUS.md`.
- New work starts from `main`, so finished work has to get there: open a PR when you are done. Before you start, look for newer work with `git fetch && git branch -r --no-merged origin/main`. Two different TrailPulse 2.2.4 builds were made because nobody looked.
- Check what another agent or an old note claims against the code before you build on it.
