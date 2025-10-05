# Glossary

## Architecture & Patterns
- **MVVM**: Model–View–ViewModel. Views are declarative; ViewModels expose presentation-ready state and handle side effects.
- **DI (Dependency Injection)**: Providing dependencies via initializers or environment rather than singletons.
- **Reducer**: Pure function handling state transitions from actions (MVI-style).
- **Coordinator**: Object responsible for navigation and flow orchestration.

## Swift/SwiftUI
- **@Observable / @Bindable**: SwiftUI Observation types for state and bindings.
- **Strict Concurrency = complete**: Compiler mode surfacing isolation/Sendable issues early.
- **TaskGroup**: Structured concurrency primitive for fan-out/fan-in.

## Design System
- **Design Tokens**: Named, reusable design values (colors, spacing, typography).
- **AgentOS Components**: Reusable UI primitives prefixed with `DS` (e.g., `DSButton`).

## Localization
- **String Catalogs (.xcstrings)**: Xcode’s modern localization store with auto-extraction.
- **Auto-generated localization**: Using string literals so Xcode extracts keys automatically.
- **RTL**: Right-to-left layout languages; ensure mirrored UI and proper alignment.

## Tooling & CI
- **SwiftFormat / SwiftLint**: Formatting and linting tools enforced in CI.
- **Danger**: PR automation for policy checks.

## Misc
- **WCAG AA**: Accessibility contrast and behavior target.
- **DocC**: Documentation comments and bundles for Swift.

