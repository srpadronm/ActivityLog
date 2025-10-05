# Code Style Guide

## Context

Global code style rules for Agent OS projects.

> Note: For Swift/SwiftUI, views are intentionally “dumb.” See `code-style/swift-style.md` §13.0.1 and `best-practices.md` → Architecture for the separation-of-concerns rule.

> Precedence: Language- or platform-specific guides (e.g., `code-style/swift-style.md`) override this general guide when guidance conflicts.

> See also: `glossary.md` for definitions of terms like MVVM, DI, tokens, and String Catalogs.

> Authoring: See `authoring.md` for how to structure and update standards.

<conditional-block context-check="general-formatting">
IF this General Formatting section already read in current context:
  SKIP: Re-reading this section
  NOTE: "Using General Formatting rules already in context"
ELSE:
  READ: The following formatting rules

## General Formatting

### Indentation
- Use 2 spaces for indentation (never tabs)
- Maintain consistent indentation throughout files
- Align nested structures for readability

### Naming Conventions
- **Methods and Variables**: Use snake_case (e.g., `user_profile`, `calculate_total`)
- **Classes and Modules**: Use PascalCase (e.g., `UserProfile`, `PaymentProcessor`)
- **Constants**: Use UPPER_SNAKE_CASE (e.g., `MAX_RETRY_COUNT`)

### String Formatting
- Use single quotes for strings: `'Hello World'`
- Use double quotes only when interpolation is needed
- Use template literals for multi-line strings or complex interpolation

### Code Comments
- Add brief comments above non-obvious business logic
- Document complex algorithms or calculations
- Explain the "why" behind implementation choices
- Never remove existing comments unless removing the associated code
- Update comments when modifying code to maintain accuracy
- Keep comments concise and relevant
</conditional-block>

<conditional-block task-condition="swift" context-check="swift-style">
IF current task involves writing or updating Swift or SwiftUI:
  IF swift-style.md already in context:
    SKIP: Re-reading this file
    NOTE: "Using Swift style guide already in context"
  ELSE:
    READ: @.agent-os/standards/code-style/swift-style.md
ELSE:
  SKIP: Swift style guide not relevant to current task
</conditional-block>

<conditional-block task-condition="ui" context-check="design-system">
IF current task involves building or updating UI components or screens:
  IF design-system.md already in context:
    SKIP: Re-reading this file
    NOTE: "Using Design System standards already in context"
  ELSE:
    READ: @.agent-os/standards/code-style/design-system.md
ELSE:
  SKIP: Design System guide not relevant to current task
</conditional-block>

<conditional-block task-condition="localization" context-check="localization">
IF current task involves internationalization (i18n) or localization (l10n):
  IF localization.md already in context:
    SKIP: Re-reading this file
    NOTE: "Using Localization standards already in context"
  ELSE:
    READ: @.agent-os/standards/code-style/localization.md
ELSE:
  SKIP: Localization guide not relevant to current task
</conditional-block>

<conditional-block context-check="tech-stack">
IF platform or architectural choices are needed for the task:
  IF tech-stack.md already in context:
    SKIP: Re-reading this file
    NOTE: "Using Tech Stack defaults already in context"
  ELSE:
    READ: @.agent-os/standards/tech-stack.md
ELSE:
  SKIP: Tech Stack defaults not required for current task
</conditional-block>
