# Claimora

Claimora is an offline-first Flutter awareness app that helps people who do not know where to begin when preparing a complaint. It brings structured definitions, rights, responsibilities, and step-by-step guidance into one place so users can make informed selections and retain a record of their decisions and learning.

## Structure

| Path | Purpose |
|---|---|
| `Source-Code/` | Flutter application, run from this folder (`pubspec.yaml`, `lib/`, `assets/content/`). |
| `IMPLEMENTATION_PLAN.md` | Goal, screens, data model, milestones M1–M6 and verification plan. |
| `setup/` | Commit-progression agent (`.agents/skills/`), `AGENTS.md`, `COMMIT_COMMAND.md`, `README.md`. |
| `assets/screenshots/` | Development screenshots (`01-...png` through `06-...png`), documentation only. |
| `apk/` | Release `.apk` / `.aab` artifacts, generated only. |
| `PROMPT.md` | Ready-to-paste build prompt filled in for Claimora. |
| `CHANGELOG.md` | Two-commit progression history. |

## Development

```powershell
cd Source-Code
flutter pub get
flutter run -d chrome --web-port=8080
flutter run                 # connected Android device / emulator
flutter analyze
flutter test
```

`assets/content/` holds the bundled JSON content (glossary, rights and responsibilities, guide) so the app works without a network connection. Content is general awareness, not legal advice.

## Commit workflow

Commits use `setup/.agents/skills/commit-progression-changelog-builder/SKILL.md`: a primary commit with your chosen message, a separate `docs(changelog): record progression for <hash>` commit, then a push to `origin`.
