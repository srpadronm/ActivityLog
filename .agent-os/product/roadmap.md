# Product Roadmap

## Phase 1: Today Tab Foundations

**Goal:** Establish the design system and deliver a polished Today tab that proves the one-tap capture experience.
**Success Criteria:** Pilot users launch and switch activities from favorites, recents, or search with <5% manual edits, and 90% report the live banner keeps them aware of the active timer.

### Features

- [ ] Design system foundations - Define typography, color tokens, cards, banners, and tab bar components in SwiftUI `M`
- [ ] Today tab UI with dummy view models - Layout favorites grid, recents carousel, search bar, and summary card using placeholder data `M`
- [ ] Auto-switching timer engine - Enforce exclusive timers, background recovery, and state broadcasting `L`
- [ ] Active session banner - Persist a live timer banner pinned above the tab bar with switch/stop controls `M`
- [ ] Today tab use cases & Core Data integration - Wire capture, summary aggregation, and persistence into real data flows `L`
- [ ] Daily timeline & summary cards - Surface chronological entries and rollups for the current day `M`
- [ ] Quick notes on entries - Allow short annotations on activity switches `S`

### Dependencies

- SwiftUI navigation shell and tab bar scaffolding
- Core Data schema for activities, sessions, and summaries
- Sample activity template content for favorites and recents

## Phase 2: History Insights Workspace

**Goal:** Provide multi-interval analytics that help users understand patterns without leaving the device.
**Success Criteria:** Weekly and monthly aggregates differ by ≤10% from manually curated spreadsheets across five pilot users.

### Features

- [ ] History tab UI with dummy view models - Build day/week/month pages with timeline tiles, filter chips, and empty states `M`
- [ ] Aggregation engine - Compute rolling totals, trends, and comparisons for activities and groups `M`
- [ ] Focus versus coordination classification - Auto-bucket activities to contextualize effort split `S`
- [ ] Review mode flags - Let users and managers star entries for follow-up discussions `S`
- [ ] Saved filters & segments - Store common slices such as project or tag `M`
- [ ] CSV export & share sheet - Export selected intervals directly from the History tab `S`

### Dependencies

- Phase 1 design tokens and Core Data entities
- Analytics aggregation layer with background refresh support
- Lightweight tagging and classification model

## Phase 3: Activities & Settings for Teams

**Goal:** Manage the activity catalog and configuration so individuals and teams can adopt consistent workflows.
**Success Criteria:** Pilot teams import a shared template, adjust settings, and automate exports without manual spreadsheet edits.

### Features

- [ ] Activities tab UI with dummy view models - Present grouped libraries, detail sheets, and template galleries `M`
- [ ] Activity management use cases - Create, reorder, and retire activities with Core Data integration `M`
- [ ] Template sharing bundles - Export/import curated activity sets for teams `M`
- [ ] Settings tab UI with dummy view models - Surface privacy toggles, export schedules, and notification preferences `S`
- [ ] Export automation & notifications - Schedule calendar/file exports and alert on gaps or streaks `M`
- [ ] Accessibility polish & localization - Support Dynamic Type, VoiceOver, and initial locales `S`

### Dependencies

- Phase 2 analytics outputs and tagging metadata
- Local data encryption and backup strategy
- App Store/TestFlight distribution assets

