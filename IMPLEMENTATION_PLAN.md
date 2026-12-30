# Implementation Plan — Claimora

## Goal

**Statement**: People may not know where to begin when they need to learn about complaint preparation. Claimora provides a structured awareness resource with important definitions, rights, responsibilities, and guidance.

**Outcome / use**: Users can identify complaint preparation in one place, make informed selections, and retain a record of their decisions or learning. On opening the app, they can browse plain-language definitions, rights and responsibilities, and a step-by-step checklist for preparing a complaint — completely offline, with selections, notes, bookmarks and progress saved on the device.

## Screens & bottom navigation

Bottom navigation (4 items):

| Item | Screen | Purpose |
|---|---|---|
| Home | `HomeScreen` | Overview, quick entry points, "Start preparing" call to action, saved selections, bookmarks and learning progress |
| Learn | `LearnScreen` | Searchable glossary of complaint-related definitions and concepts, expandable detail cards, bookmarking |
| Rights | `RightsScreen` | Rights and responsibilities presented as clear, categorized lists with explanatory notes |
| Guide | `GuideScreen` | Numbered step-by-step complaint preparation flow with an interactive checklist, evidence tips, and a template outline |

Supporting screens: `TermDetailScreen`, `StepDetailScreen`, `AboutScreen` (disclaimer: general awareness, not legal advice).

## Data model & local persistence (offline-first)

- `GlossaryEntry`: `id`, `term`, `shortDefinition`, `details`, `category`, `relatedIds`.
- `RightOrDuty`: `id`, `title`, `body`, `kind` (`right` | `responsibility`), `category`.
- `GuideStep`: `id`, `order`, `title`, `summary`, `actions`, `tips`, `checklistItems`.
- `ChecklistState`: `completedItemIds`, `bookmarkedTermIds`, `notesById`, `savedSelections` (chosen complaint pathway/category and selected guidance items with timestamps), `visitedContentIds`.
- Content ships as bundled JSON assets under `assets/content/` (`glossary.json`, `rights.json`, `guide.json`), parsed with `dart:convert` — no network required.
- Progress and bookmarks persist locally via `shared_preferences` (key-value JSON), with an in-memory fallback so the UI still works if persistence is unavailable. No login, no account, no analytics.

## Theme

Material 3, light and dark themes following system brightness, seed color teal (`0xFF00695C`), readable typography (minimum 14sp body), adequate contrast, accessible tap targets and semantic labels. Uses `Theme.of(context).colorScheme` throughout; no hardcoded screen colors.

## lib/ file structure

```
lib/
  main.dart
  app.dart
  theme/app_theme.dart
  models/glossary_entry.dart
  models/right_or_duty.dart
  models/guide_step.dart
  models/checklist_state.dart
  data/content_repository.dart
  data/preferences_store.dart
  state/app_state.dart
  widgets/app_shell.dart
  widgets/section_card.dart
  widgets/progress_indicator_card.dart
  screens/home_screen.dart
  screens/learn_screen.dart
  screens/term_detail_screen.dart
  screens/rights_screen.dart
  screens/guide_screen.dart
  screens/step_detail_screen.dart
  screens/about_screen.dart
```

## Milestones

| Milestone | Delivers | Screenshot |
|---|---|---|
| M1 | Flutter project scaffold (`flutter create`), `app.dart`, Material 3 light/dark `app_theme.dart`, 4-item `AppShell` bottom navigation with placeholder screens | `01-home-shell.png` |
| M2 | Content models + bundled JSON assets + `ContentRepository` + unit tests verifying all content loads and parses | `02-learn-content.png` |
| M3 | Home screen: overview cards, progress summary, saved selections/bookmarks, quick navigation, "Start preparing" CTA | `03-home.png` |
| M4 | Learn screen + term detail: search, category filter, expandable definitions, bookmarks | `04-learn.png` |
| M5 | Rights & responsibilities screen: categorized right/duty lists with detail views | `05-rights.png` |
| M6 | Guide screen + step detail: numbered steps, interactive checklist, `PreferencesStore` persistence, About/disclaimer, final analyze + test | `06-guide.png` |

**Verification at each milestone**: `flutter analyze` → 0 errors; `flutter test` → passing; run `flutter run -d chrome --web-port=8080` and capture the numbered screenshot into `assets/screenshots/`.

## Risks / open questions

- **Tooling**: `flutter`, `adb` and `python` were MISSING in the Step 1 audit; Flutter SDK must be installed before M1 can be scaffolded, tested, run or built into APK/AAB.
- **Content scope**: Definitions, rights and responsibilities depend on jurisdiction. Content will be framed as general awareness with an explicit "not legal advice" disclaimer; confirm whether a specific country/context should be targeted.
- **Outcome confirmation**: The Outcome above is proposed from your Statement — confirm or revise before M1.
- **Commit checkpoints**: Every change requires your "Commit these files?" reply; no keylogger tooling or keystroke logs are used in commits.
