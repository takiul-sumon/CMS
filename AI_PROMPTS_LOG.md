# AI Usage Log

Chronological log of prompts used during development of **Notice 101** (`cms`).

1. **Prompt 1 — Initial Git Repository Setup**
   - `git init`, `git add README.md`, `git commit -m "first commit"`, `git branch -M main`, `git remote add origin https://github.com/takiul-sumon/CMS.git`, `git push -u origin main`.
2. **Prompt 2 — Full Project Push**
   - `add total cms folder to github....right now just readme file is now on remote` (committed all Flutter scaffold files and pushed to `main`).
3. **Prompt 3 — Stack & Scope Clarification**
   - Confirmed building the application in **Flutter** (matching the Notice 101 PDF specification and existing repository) with configurable `5s` / `0.5s` mock API delay, deterministic debug switches, and all Must-have + Bonus features.
4. **Prompt 4 — Notice 101 Full Implementation**
   - `Build a complete, production-ready Flutter application for Notice 101 strictly following the specifications, wireframes, states, stack, architecture, and rules in Assessment Brief.pdf.`
   - Generated:
     - Bilingual 12-notice mock dataset (`assets/data/notices.json`) and EN/BN `easy_localization` JSON files (`assets/translations/`).
     - Material 3 light/dark themes (`#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`) with `ThemeExtension` tokens and persisted theme mode.
     - Feature-first layered `features/notices/{data,domain,presentation}` architecture using Freezed, `json_serializable`, Riverpod codegen (`riverpod_annotation`), `go_router`, `dio` mock adapter, and `SharedPreferences`.
     - Unit and widget tests covering the 5-second loading skeleton, empty/caught-up states, error + retry, optimistic read + double-tap guard + rollback, persistence across restart, EN/BN switching, and light/dark mode.
