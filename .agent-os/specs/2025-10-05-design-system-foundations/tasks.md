# Spec Tasks

## Tasks

- [x] 1. Establish design token infrastructure
  - [x] 1.1 Outline typography ramp and spacing scale in collaboration with design
  - [x] 1.2 Implement the `DesignTokens` namespace with typography scale and spacing constants
  - [x] 1.3 Add SwiftUI previews and inline docs showing token usage across dynamic type sizes
  - [x] 1.4 Review token implementation with design/engineering stakeholders

- [ ] 2. Build semantic color system
  - [ ] 2.1 Audit required color categories and light/dark use cases
  - [ ] 2.2 Define Color asset sets or structs for background, surface, accent, and status categories
  - [ ] 2.3 Expose SwiftUI `Color` extensions and document usage/contrast guidance
  - [ ] 2.4 Validate color tokens in previews across light/dark modes

- [ ] 3. Implement reusable card components
  - [ ] 3.1 Document card states, content slots, and edge cases
  - [ ] 3.2 Build `ActivityCard` and `SummaryCard` views with configurable content slots and state styling
  - [ ] 3.3 Create preview groups covering light/dark mode, dynamic type, and edge cases
  - [ ] 3.4 Peer review component implementations for alignment with spec

- [ ] 4. Implement live timer banner component
  - [ ] 4.1 Define banner scenarios (active, paused, hidden) and interaction requirements
  - [ ] 4.2 Implement `LiveTimerBanner` handling safe areas, action buttons, and no-timer fallback
  - [ ] 4.3 Add previews for active, paused, and hidden states plus Today tab integration
  - [ ] 4.4 Validate behavior through manual interaction walkthroughs

- [ ] 5. Deliver branded tab bar styling and documentation
  - [ ] 5.1 Capture visual/interaction requirements for custom tab bar appearance
  - [ ] 5.2 Implement `ActivityTabBarStyle` applying tokens, indicators, and badge treatments
  - [ ] 5.3 Compile design system reference docs and ensure preview index coverage
  - [ ] 5.4 Review tab bar experience within integrated Today tab mock
