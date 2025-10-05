# Authoring Standards (How to write and update these docs)

## Voice & Tone
- Be concise and prescriptive. Prefer imperative bullets over prose.
- Highlight non-negotiables with bold text.
- Use examples with ✅/❌ for clarity.

## Structure & Numbering
- Start files with a short Purpose line and a horizontal rule.
- Use sequential numeric sections (## 1), ## 2), …). Keep numbering stable.
- Subsections use dotted notation (e.g., 13.0, 13.1). Avoid skipping numbers.

## Cross-linking
- Cross-link related files at the top (e.g., Design System, Localization, Tech Stack).
- Add a “Precedence” note when a language-specific guide overrides a general rule.

## Code Examples
- Use minimal, runnable snippets. Prefer SwiftUI + modern APIs.
- Demonstrate design tokens and localization in UI examples.
- Avoid excessive comments; explain only non-obvious rationale.

## Terminology
- Use terms defined in `glossary.md`. Add new terms there before using widely.

## Change Management
- Keep edits scoped; avoid unrelated refactors in the same change.
- After edits: run format/lint locally and update cross-links if headings move.
- When adding large sections, include a short migration or checklist.

## Accessibility & Internationalization
- Ensure examples include a11y labels and consider RTL where relevant.
- Prefer auto-generated localization patterns by default.

## Review Checklist
- Sections numbered sequentially
- Links valid and relative
- Examples compile conceptually
- Precedence notes present where needed

