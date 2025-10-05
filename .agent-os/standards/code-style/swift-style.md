# AgentOS Swift & SwiftUI Code Style

> **Purpose**: Ensure consistent, readable, and high‑quality Swift/SwiftUI across AgentOS.

---

## 0) At a Glance

- **Architecture**: MVVM + DI, Swift Concurrency, SwiftUI Observation
- **Views**: Dumb views only — see §13.0.1 and `best-practices.md` → Architecture
- **Tech Stack**: See `../tech-stack.md` for platform/version defaults
- **Tooling**: Latest stable Swift **5.10+** + latest stable Xcode (pin exact versions in repo)
- **A11y/Perf**: Non‑negotiable requirements
- **Design System**: Use AgentOS Design System components and tokens (see `design-system.md`)
- **Localization**: Auto-generated localization with String Catalogs (see `localization.md`)

---

## 1) Principles

- **Clarity over cleverness**
- **Safety first** (optionals, concurrency, errors)
- **Single responsibility** per type/file
- **Testable architecture** (MVVM + DI)
- **Accessibility & performance** are requirements, not extras
- **Design System First**: Use AgentOS design tokens and components before custom styling
- **Localization Ready**: Write code with internationalization in mind from day one

---

## 2) Tooling & Baseline

- **Swift**: latest stable **5.x** (pin exact version in `README` and `.xcode-version` if used)
- **Xcode**: latest stable (pin exact build in `README`)
- **Package Manager**: SwiftPM (commit Package.resolved)
- **Format**: SwiftFormat (CI‑enforced)
- **Lint**: SwiftLint (CI‑enforced)
- **Static analysis**: Treat warnings as errors in CI
- **Concurrency checks**: Strict Concurrency = `complete`; actor data‑race checks on in Debug

**Example `.swiftformat`**
```ini
--maxwidth 120
--wraparguments after-first
--wrapcollections before-first
--commas inline
--self remove
```

**Example `.swiftlint.yml`**
```yaml
line_length: 120
opt_in_rules:
  - closure_spacing
  - empty_count
  - explicit_init
  - unowned_variable_capture
  - fatal_error_message
```

---

## 3) Language Goals Snapshot

- **Safe by design**: Optionals, strict concurrency, type inference
- **Fast & predictable**: Prefer value semantics, copy‑on‑write, and `final` classes
- **Expressive & concise**: Pattern matching, result builders, and macros when they aid clarity
- **Interoperable**: Keep FFI boundaries clear; isolate platform‑specific code behind protocols
- **Evolvable & open**: Availability annotations and documented API contracts
- **Caution**: Avoid `nonisolated(unsafe)` unless invariants are documented and tested

---

## 4) Naming

- Types: `PascalCase`; functions/vars/constants: `camelCase`
- Protocols describe capability: `...Providing`, `...Servicing`, `...Coordinating`
- Async funcs start with a verb: `fetchUser()`, `loadCache()`
- Boolean: positive phrasing `isEnabled`, `hasAccess`
- Views end with `View`: `SettingsView`

---

## 5) Formatting Essentials

- **Imports**: one per line; group `Foundation`/`SwiftUI` first, local modules next, third‑party last
- **Spacing**: 1 empty line between member groups; no trailing spaces
- **Visibility** before attributes: `public final class`
- Prefer `let` over `var`
- Use `// MARK:` to group: Lifecycle, Properties, Body, Methods

---

## 6) Access Control & Immutability

- Default to `internal`; use `private` to hide implementation details; `fileprivate` rarely
- Prefer value types (`struct`, `enum`) over classes; mark classes `final` unless subclassing

---

## 7) Optionals & Early Exits

- Prefer `guard` for preconditions; `if let` for local branching
- Avoid force‑unwraps. If a state is truly impossible, fail fast with `preconditionFailure("reason")`

```swift
func configure(with user: User?) {
    guard let user else { return }
    name = user.displayName
}
```

---

## 8) Errors

- Domain‑scoped `Error` enums; wrap underlying errors
- Prefer `throws` over callback error channels; don’t mix `Result` and `throws` in the same API
- Map domain errors to user‑visible strings in the Presentation layer

```swift
enum AuthError: Error { case invalidCredentials, network(URLError) }
```

> Swift 5.x doesn’t have typed `throws`; keep typing at the value level (error enums) and document mapping.

---

## 9) Concurrency

- Prefer **async/await**; use `Task {}` only at UI boundaries and **cancel on disappear**
- Use **actor isolation** for shared mutable state; mark UI‑facing APIs `@MainActor`
- Use `TaskGroup` for fan‑out/fan‑in and propagate cancellation
- Keep **Strict Concurrency = complete** to surface `Sendable`/isolation issues early
- Avoid detached tasks for app work; prefer structured concurrency
- For Observation models, mark derived caches/tasks with `@ObservationIgnored`

```swift
@MainActor @Observable final class SessionViewModel { /* ... */ }
```

---

## 10) Dependency Injection

- Use **initializer injection**; avoid singletons
- For cross‑cutting concerns, use a lightweight environment wrapper

```swift
protocol UserServicing { func user() async throws -> User }

@Observable
final class ProfileViewModel {
    private let userService: UserServicing
    init(userService: UserServicing) { self.userService = userService }
}
```

---

## 11) Design System Integration

> **Reference**: See `design-system.md` for complete design system documentation.

### 11.0 Design System Usage

**Always use AgentOS Design System components and tokens:**

```swift
// ✅ Good - Use design system components
DSButton("Sign In", style: .primary) { }
DSInput(title: "Email", text: $email)
DSCard { content }

// ✅ Good - Use design tokens
.font(.system(size: DesignTokens.Typography.headline))
.foregroundColor(DesignTokens.Color.textPrimary)
.padding(DesignTokens.Spacing.md)

// ❌ Bad - Hardcoded values
.font(.system(size: 17))
.foregroundColor(.black)
.padding(16)
```

### 11.1 Design System Components

**Use AgentOS components instead of custom implementations:**

```swift
// ✅ Good - Design system components
DSButton("Action", style: .primary, size: .medium) { }
DSInput(title: "Field", text: $value, style: .standard)
DSCard(padding: .md, shadow: .medium) { content }

// ❌ Bad - Custom components
Button("Action") { }
TextField("Field", text: $value)
VStack { content }.padding().background(.white)
```

### 11.2 Design Tokens

**Use design tokens for all styling:**

```swift
// ✅ Good - Design tokens
.font(.system(size: DesignTokens.Typography.headline, weight: DesignTokens.Typography.semibold))
.foregroundColor(DesignTokens.Color.textPrimary)
.padding(DesignTokens.Spacing.lg)
.background(DesignTokens.Color.surface)
.clipShape(RoundedRectangle(cornerRadius: DesignTokens.BorderRadius.md))

// ❌ Bad - Hardcoded values
.font(.system(size: 17, weight: .semibold))
.foregroundColor(.black)
.padding(24)
.background(.white)
.clipShape(RoundedRectangle(cornerRadius: 8))
```

---

## 12) Localization Integration

> **Reference**: See `localization.md` for complete localization documentation.

### 12.0 Auto-Generated Localization (iOS 16+)

**Use string literals directly - Xcode auto-generates localization keys:**

```swift
// ✅ Good - Auto-generated localization
Text("Welcome to AgentOS")
Button("Sign In") { }
Text("Hello, \(userName)!")
Text("You have \(count) items")

// ❌ Bad - Manual key management (legacy)
Text("auth.login.title")
Button("auth.login.button.signIn") { }
Text("user.profile.greeting \(userName)")
```

### 12.1 String Interpolation

**Swift automatically handles localization with interpolation:**

```swift
// ✅ Good - Auto-localized interpolation
Text("Hello, \(userName)!")
Text("You have \(itemCount) items")
Text("Price: \(price, format: .currency(code: "USD"))")
Text(date, style: .relative)

// ❌ Bad - Manual formatting
Text("Hello, " + userName + "!")
Text("You have \(count) followers")
```

### 12.2 Date and Number Formatting

**Use Swift's built-in localized formatting:**

```swift
// ✅ Good - Localized formatting
Text(date, style: .relative)
Text(date, format: .dateTime.day().month().year())
Text(price, format: .currency(code: "USD"))
Text(count, format: .number)

// ❌ Bad - Manual formatting
Text(dateFormatter.string(from: date))
Text("$\(price)")
Text("\(count)")
```

---

## 13) SwiftUI Conventions

### 13.0 App Structure

- `App` + `Scene` entry points; keep scenes thin and delegate to coordinators/view models
- Scope UIKit/AppKit/WatchKit integrations to dedicated adapters
- Import `Observation` when using `@Observable`, `@Bindable`
- Import AgentOS Design System components and localization

### 13.0.1 View Responsibilities (Dumb Views)
- Views are declarative; keep them free of business logic.
- No data fetching, parsing, service calls, or model mutations inside views.
- Views consume presentation-ready state from a `ViewModel` and emit user intents.
- Use `@State` only for ephemeral UI concerns; move derived/data logic to the `ViewModel`.
- Navigation side effects, transformations, and error mapping live in coordinators/view models/reducers.

### 13.1 File Layout for Views

```swift
import SwiftUI
import Observation
import AgentOSCore

struct ProfileView: View {
    // MARK: - State
    @State private var viewModel: ProfileViewModel

    // MARK: - Init
    init(viewModel: @autoclosure @escaping () -> ProfileViewModel) {
        _viewModel = State(initialValue: viewModel())
    }

    // MARK: - Body
    var body: some View {
        content
            .navigationTitle("Profile") // Auto-localized
            .task { await viewModel.load() }
    }

    private var content: some View {
        DSCard {
            VStack(spacing: DesignTokens.Spacing.md) {
                switch viewModel.state {
                case .loading: 
                    ProgressView()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                case .error(let message): 
                    ErrorView(message: message, retry: { Task { await viewModel.load() } })
                case .loaded(let user): 
                    UserHeader(user: user)
                }
            }
        }
        .padding(DesignTokens.Spacing.md)
    }
}
```

### 13.2 State Management

- `@State` for local/transient state and owning `@Observable` models constructed in the view
- `@Bindable` to pass `@Observable` models into children for editing
- `@Environment`/`@EnvironmentObject` for cross‑cutting concerns (sparingly)
- Use design system components for consistent state representation

### 13.3 Modifiers Order

1) Content & layout → 2) Design System styling → 3) Interactions → 4) Accessibility → 5) Localization

### 13.4 Navigation

- Prefer `NavigationStack` + typed `enum Route: Hashable`
- Centralize deep‑link parsing in a coordinator
- Use auto-localized navigation titles

### 13.5 Previews

- Always include a `#Preview` with deterministic data and light/dark variants
- Test with different languages and RTL layouts

```swift
#Preview("Loaded") { ProfileView(viewModel: .mockLoaded) }
#Preview("Error")  { ProfileView(viewModel: .mockError) }
#Preview("RTL") { 
    ProfileView(viewModel: .mockLoaded)
        .environment(\.layoutDirection, .rightToLeft)
}
```

### 13.6 Lists & IDs

- Use stable IDs (`id: \.id`); avoid `UUID()` in `ForEach` unless data is truly ephemeral
- Use design system components for list items

### 13.7 Accessibility

- Provide labels, traits, Dynamic Type; target **WCAG AA** minimum
- Use localized accessibility labels

```swift
Image(systemName: "person.circle")
    .accessibilityLabel("Profile picture") // Auto-localized
```

### 13.8 Design System Integration

- Use AgentOS Design System components and tokens
- Don't hardcode colors, fonts, or spacing

```swift
// ✅ Good - Design system
.font(.system(size: DesignTokens.Typography.headline))
.foregroundColor(DesignTokens.Color.textPrimary)
.padding(DesignTokens.Spacing.md)

// ❌ Bad - Hardcoded values
.font(.system(size: 17))
.foregroundColor(.black)
.padding(16)
```

### 13.9 Animations

- Prefer implicit animations with `.animation(_, value:)`; use `withAnimation` for transitions
- Use design system timing and easing

---

## 14) ViewModel Pattern (MVVM)

```swift
import Observation
import AgentOSCore

@Observable
final class ProfileViewModel {
    enum State { case loading, loaded(User), error(String) }
    private(set) var state: State = .loading

    private let userService: UserServicing

    init(userService: UserServicing) { self.userService = userService }

    func load() async {
        state = .loading
        do {
            let user = try await userService.user()
            state = .loaded(user)
        } catch {
            // Use localized error messages
            state = .error(error.localizedDescription)
        }
    }
}

// MARK: - Mock Data
extension ProfileViewModel {
    static var mock: ProfileViewModel {
        let viewModel = ProfileViewModel(userService: MockUserService())
        viewModel.state = .loaded(User.mock)
        return viewModel
    }
}
```

---

## 15) Networking

- `URLSession` async APIs via a `NetworkClient` protocol
- Models are `Codable`; use `JSONDecoder.keyDecodingStrategy = .convertFromSnakeCase` as needed
- Timeouts and retries are explicit; no silent infinite retries

---

## 16) Persistence

### 14.1 Key-Value Settings

- Use `@AppStorage` or `UserDefaults` for lightweight user preferences (Bool, Int, String, Data).
- Namespace keys with feature prefixes (`profile.isFirstRun`) to avoid collisions.
- Register defaults at launch so unset keys always produce deterministic results.

### 14.2 Structured & Relational Data

- Favor Core Data when you need relationships, complex queries, undo, or NSFetchedResultsController support.
- Plan schema evolution: define explicit migrations and cover them with lightweight/custom migration tests.
- Perform writes on background contexts/queues and merge back on the main actor for UI-driven reads.
- Expose persistence via repositories or async sequences rather than binding SwiftUI views directly to managed objects.

### 14.3 File & Blob Storage

- Persist large binary payloads (images, exports, caches) with `FileManager` under scoped directories (`.cachesDirectory`, `.applicationSupportDirectory`).
- Design file naming/versioning strategies and purge policies; clear caches on memory warnings or sign-out.
- Wrap file IO in helpers that surface domain-specific errors instead of raw POSIX/URLError codes.

### 14.4 Concurrency & Performance

- Offload heavy IO to background tasks; hop back to the main actor when touching UI state.
- Batch writes and debounce high-frequency syncs to reduce disk churn.
- Use `BGTaskScheduler`/`performBackgroundTask` to finish long-running saves as the app backgrounds.

### 14.5 Sync, Security & Testing

- Gate optional cloud sync (CloudKit, iCloud Keychain) behind feature flags and document fallbacks when offline.
- Encrypt sensitive data via Keychain/Secure Enclave; never persist secrets in plain text.
- Provide seed/reset utilities so UI tests can bootstrap deterministic datasets.
- Log migrations and storage failures through the telemetry pipeline; surface clear recovery paths to users when possible.

---

## 17) Logging & Telemetry

- Wrap `os.Logger`; avoid `print` in production

```swift
import os
let log = Logger(subsystem: "com.agentos.app", category: "network")
log.info("Started request: \(url.absoluteString)")
```

---

## 18) Testing

- **Unit tests** for view models, services, mappers
- Prefer protocol‑backed test doubles; avoid `@testable` white‑box where possible

---

## 19) Documentation

- Public API documented with DocC style comments

```swift
/// Fetches the current user profile from the backend.
/// - Returns: The authenticated `User`.
/// - Throws: `AuthError` when authentication fails.
func fetchUser() async throws -> User { /* ... */ }
```

---

## 20) Git Hygiene

- Conventional commits: `feat:`, `fix:`, `refactor:`, `test:`, `build:`, `chore:`
- Small PRs (< 400 LOC) with description and UI screenshots when applicable

---

## 21) Do/Don't Quick Sheet

**Do**
- Prefer composition over inheritance
- Use `Result` **or** `throws`, not both
- Keep views small and as stateless as feasible

**Don’t**
- Hardcode strings/colors in views
- Block the main thread with sync I/O
- Hide side effects in property observers

---

## 22) Ready‑to‑Paste Templates

**Feature View File**
```swift
import SwiftUI
import Observation

struct <#Feature#>View: View {
    @State private var viewModel: <#Feature#>ViewModel
    init(viewModel: @autoclosure @escaping () -> <#Feature#>ViewModel) {
        _viewModel = State(initialValue: viewModel())
    }
    var body: some View { content }
    private var content: some View { Text("Hello") }
}

#Preview { <#Feature#>View(viewModel: .mock) }
```

**ViewModel File**
```swift
import Observation

@Observable
final class <#Feature#>ViewModel {
    enum State { case loading, ready }
    private(set) var state: State = .loading
    init() {}
}
```

**Service Protocol**
```swift
protocol <#Name#>Servicing {
    associatedtype Output
    func execute() async throws -> Output
}
```

---

# CI Appendix (drop‑in)

## A) Xcode build settings via `.xcconfig`

Create `Configs/Debug.xcconfig` and `Configs/CI.xcconfig` and assign to targets/schemes.

**`Configs/Debug.xcconfig`**
```xcconfig
SWIFT_STRICT_CONCURRENCY = complete
OTHER_SWIFT_FLAGS = $(inherited) -Xfrontend -warn-concurrency -Xfrontend -enable-actor-data-race-checks
SWIFT_TREAT_WARNINGS_AS_ERRORS = NO
ENABLE_TESTABILITY = YES
```

**`Configs/CI.xcconfig`**
```xcconfig
SWIFT_STRICT_CONCURRENCY = complete
OTHER_SWIFT_FLAGS = $(inherited) -Xfrontend -warn-concurrency
SWIFT_TREAT_WARNINGS_AS_ERRORS = YES
ENABLE_TESTABILITY = YES
```

> If you need runtime exclusivity checks in Debug, add: `SWIFT_ENFORCE_EXCLUSIVE_ACCESS = full`.

## B) GitHub Actions workflow (`.github/workflows/ios-ci.yml`)

```yaml
name: iOS CI
on:
  pull_request:
    branches: [ main ]
  push:
    branches: [ main ]

jobs:
  build-test:
    runs-on: macos-latest
    steps:
      - uses: actions/checkout@v4

      - name: Select Xcode
        run: sudo xcode-select -s "/Applications/Xcode.app/Contents/Developer"

      - name: SwiftFormat (lint)
        run: swiftformat --lint .

      - name: SwiftLint
        run: swiftlint --strict

      - name: Resolve SPM
        run: xcodebuild -resolvePackageDependencies -scheme AgentOS

      - name: Build & Test
        run: |
          set -o pipefail
          xcodebuild \
            -scheme AgentOS \
            -destination 'platform=iOS Simulator,name=iPhone 16' \
            -configuration Debug \
            -derivedDataPath DerivedData \
            build test | xcpretty
```

## C) Danger rules (`Dangerfile.swift`)

```swift
import Danger
let danger = Danger()

// Enforce small PRs
if (danger.github.pullRequest.additions + danger.github.pullRequest.deletions) > 400 {
  warn("Large PR (>400 LOC). Consider splitting.")
}

// Require description
if danger.github.pullRequest.body?.isEmpty ?? true {
  fail("Add a PR description with context and screenshots for UI changes.")
}

// Ensure format/lint ran (look for CI job outputs)
let logs = danger.git.modifiedFiles + danger.git.createdFiles
if !logs.contains(where: { $0.contains("swiftlint") || $0.contains("swiftformat") }) {
  message("Ensure SwiftLint/SwiftFormat jobs are part of CI and passing.")
}
```

---

## D) Local Developer Commands (optional script)

Add a `makefile` to standardize local checks.

```makefile
.PHONY: format lint test
format:
	swiftformat .

lint:
	swiftformat --lint . && swiftlint --strict

test:
	xcodebuild -scheme AgentOS -destination 'platform=iOS Simulator,name=iPhone 16' test
```

---

## 23) AgentOS Standards Integration Summary

### 20.1 Complete Integration Checklist

**Design System Integration:**
- ✅ Use `DSButton`, `DSInput`, `DSCard` components
- ✅ Use `DesignTokens.Color`, `DesignTokens.Typography`, `DesignTokens.Spacing`
- ✅ Import `AgentOSCore` for design system access
- ✅ Avoid hardcoded colors, fonts, spacing values

**Localization Integration:**
- ✅ Use string literals directly: `Text("Welcome to AgentOS")`
- ✅ Use string interpolation: `Text("Hello, \(userName)!")`
- ✅ Use localized formatting: `Text(price, format: .currency(code: "USD"))`
- ✅ Test with different languages and RTL layouts

**Code Style Integration:**
- ✅ Follow MVVM + DI architecture
- ✅ Use Swift Concurrency (`async`/`await`)
- ✅ Use SwiftUI Observation (`@Observable`, `@Bindable`)
- ✅ Follow naming conventions and formatting rules

### 20.2 Quick Reference

**Imports for Views:**
```swift
import SwiftUI
import Observation
import AgentOSCore
```

**Design System Usage:**
```swift
DSButton("Action", style: .primary) { }
.font(.system(size: DesignTokens.Typography.headline))
.foregroundColor(DesignTokens.Color.textPrimary)
.padding(DesignTokens.Spacing.md)
```

**Localization Usage:**
```swift
Text("Welcome to AgentOS")  // Auto-localized
Text("Hello, \(userName)!")  // Auto-localized with interpolation
Text(price, format: .currency(code: "USD"))  // Localized formatting
```

### 20.3 Standards References

- **Design System**: See `design-system.md` for complete component library and tokens
- **Localization**: See `localization.md` for auto-generated localization patterns
- **Swift Style**: This file - comprehensive Swift/SwiftUI coding standards

### 20.4 Development Workflow

1. **Create View**: Use design system components and auto-localized strings
2. **Create ViewModel**: Follow MVVM pattern with proper error handling
3. **Test**: Include previews with different states and languages
4. **Validate**: Run linting and formatting checks
5. **Commit**: Follow conventional commit format

---

**Versioning Note**: Keep exact Swift/Xcode versions pinned in `README` (and `.xcode-version` if you use `xcodes`/`mise`). Update this guide when those pins change.
