# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [0c38bd7] - 2026-12-30 13:30:31 IST

- **Progression**: `13ec28c` --> `0c38bd7`
- **Old Commit Hash**: `13ec28c`
- **New Commit Hash**: `0c38bd7`
- **Timestamp (IST)**: `2026-12-30 13:30:31 IST`
- **Commit Message**: `feat(claimora): create Flutter app structure, content layer and tests`

### Progression Summary
Added pubspec.yaml, analysis_options.yaml and a layered lib/ structure with theme, models, repository, state, widgets and screens.
Implemented the Material 3 light/dark shell with Home, Learn, Rights and Guide navigation, offline JSON loading and local progress persistence.
Added unit and widget tests for content parsing, checklist state and glossary search.

---

## [6fc6183] - 2026-12-30 13:23:14 IST

- **Progression**: `fe09ea0` --> `6fc6183`
- **Old Commit Hash**: `fe09ea0`
- **New Commit Hash**: `6fc6183`
- **Timestamp (IST)**: `2026-12-30 13:23:14 IST`
- **Commit Message**: `docs(claimora): prepare template and offline awareness content`

### Progression Summary
Added IMPLEMENTATION_PLAN.md with Claimora's goal, screens, data model, milestones M1-M6 and verification plan.
Filled in PROMPT.md for Claimora and rewrote README.md with the project identity, structure and development commands.
Added bundled offline awareness content under Source-Code/assets/content/: 15 glossary terms, 12 rights and responsibilities, and 6 guide steps.

---

## [a4492ce] - 2026-12-30 12:51:33 IST

- **Progression**: `d7835ad` --> `a4492ce`
- **Old Commit Hash**: `d7835ad`
- **New Commit Hash**: `a4492ce`
- **Timestamp (IST)**: `2026-12-30 12:51:33 IST`
- **Commit Message**: `chore(template): add clean Claimora project template`

### Progression Summary
Initialized the Claimora Git repository on top of the remote's initial commit with the Flutter project template.
Added the four top-level folders, root opencode.json, build prompt and two-commit changelog workflow.
Removed the keylogger tooling and all keystroke-log reporting from the skill, instructions, prompt and changelog.
Kept .gitignore focused on build output, local logs and machine-specific Android config.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Updated .gitignore to keep build output and local session logs out of Git.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

---
