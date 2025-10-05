# Spec Requirements Document

> Spec: Design System Foundations
> Created: 2025-10-05

## Overview

Establish the initial ActivityLog design system in SwiftUI by codifying typography, color tokens, and primary card, banner, and tab bar components that unify the Today tab experience.

## User Stories

### Consistent Visual Language

As a designer, I want a documented set of typography and color tokens, so that I can prototype new screens without guessing visual styles.

Designers pull discrete token values from the spec, match them to Figma styles, and hand off token names that map 1:1 to SwiftUI assets.

### Reusable UI Building Blocks

As an iOS engineer, I want reusable card and banner components, so that I can assemble the Today tab without rewriting layout and styling logic.

Engineers import shared SwiftUI views, configure them via documented modifiers, preview them in Xcode, and drop them into feature branches with consistent spacing and states.

### Cohesive Navigation Treatment

As a pilot user, I want the tab bar to feel branded yet familiar, so that I immediately recognize ActivityLog's core areas without relearning navigation.

The spec defines safe area behavior, active/inactive tab styling, and badge treatments that keep the live timer banner and navigation consistent across the app shell.

## Spec Scope

1. **Typography Tokens** - Define a scalable type ramp with semantic names (e.g., headline, label) and SwiftUI `Font` extensions.
2. **Color System** - Deliver semantic color tokens for background, surface, accent, and status states with light/dark variants.
3. **Card Components** - Provide SwiftUI card primitives for summary and activity tiles including spacing, shadows, and variants.
4. **Banner Component** - Specify a live timer banner component with size, hierarchy, and interaction affordances ready for mock data.
5. **Tab Bar Styling** - Produce a customizable tab bar style that incorporates icons, labels, and optional badges aligned with the ActivityLog brand.

## Out of Scope

- Implementing Core Data bindings or real timer logic inside the components.
- Finalizing motion design, haptics, or complex animations beyond basic state transitions.
- Accessibility audits beyond ensuring Dynamic Type support for the defined typography ramp.

## Expected Deliverable

1. SwiftUI previews demonstrating each tokenized component in isolation and within a sample Today tab layout.
2. A developer-accessible reference (Markdown or doc comments) enumerating token names, values, and usage guidelines.
3. Integrated SwiftUI modules and assets ready for reuse in subsequent Today tab feature builds without additional theming work.
