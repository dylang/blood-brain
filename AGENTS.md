# Rules for coding agents

- Blood 0.0.25 only. Run `blood guide` before writing any. It overrides what you remember of the syntax.
- Run `blood test core`, `blood test link` and `blood test app` before every pull request. Work on a branch.
- Check one package at a time. `blood check .` reports errors inside Blood's own `objc` package.
- Look at screens you change: `check-pictures` and `check-connections` in `docs/how-it-works.md` draw them.

## Never

- Never create, change or delete a calendar event. `build.sh` fails if calendar code contains a write call. Do not weaken that check.
- Never use real names, notes, companies or accounts in the app, the tests, the docs or a prompt. Invent them.
- Never write note text, secrets or tokens to a log.
- Never delete anything in a vault without asking. Archive is the default.
- Never send notes anywhere that `PRIVACY.md` does not name. Change that file in the same pull request.

Changes to `core/guard.blood`, `link/` and anything about macOS permissions need a person to review them.
