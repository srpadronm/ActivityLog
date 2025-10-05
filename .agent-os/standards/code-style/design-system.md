# AgentOS Design System Standards

> **Purpose**: Establish a systematic approach to UI development by creating reusable components and themes before building views.

---

## 1) Design System Philosophy

- **Foundation First**: Build design tokens, themes, and base components before any feature views
- **Consistency**: All UI elements follow the same visual language and interaction patterns
- **Scalability**: Components are designed to work across different contexts and screen sizes
- **Maintainability**: Changes to design tokens propagate automatically throughout the app
- **Accessibility**: Built-in accessibility features in every component

---

## 2) Design System Hierarchy

```
Design System
├── Design Tokens (Colors, Typography, Spacing, etc.)
├── Theme System (Light/Dark mode, Brand variations)
├── Base Components (Button, Input, Card, etc.)
├── Composite Components (SearchBar, UserCard, etc.)
└── Layout Components (Grid, Stack, Container)
```

---

## 3) Design Tokens

### 3.1 Color System

Create a comprehensive color palette with semantic naming:

```swift
// DesignTokens.swift
enum DesignTokens {
    enum Color {
        // Brand Colors
        static let primary = Color("Primary")
        static let secondary = Color("Secondary")
        static let accent = Color("Accent")
        
        // Semantic Colors
        static let success = Color("Success")
        static let warning = Color("Warning")
        static let error = Color("Error")
        static let info = Color("Info")
        
        // Neutral Colors
        static let background = Color("Background")
        static let surface = Color("Surface")
        static let onSurface = Color("OnSurface")
        
        // Text Colors
        static let textPrimary = Color("TextPrimary")
        static let textSecondary = Color("TextSecondary")
        static let textDisabled = Color("TextDisabled")
        
        // Border Colors
        static let border = Color("Border")
        static let borderLight = Color("BorderLight")
        static let borderDark = Color("BorderDark")
    }
}
```

### 3.2 Typography System

Define a consistent typography scale:

```swift
enum DesignTokens {
    enum Typography {
        // Font Families
        static let primaryFont = "SF Pro Display"
        static let secondaryFont = "SF Pro Text"
        static let monoFont = "SF Mono"
        
        // Font Sizes
        static let largeTitle: CGFloat = 34
        static let title1: CGFloat = 28
        static let title2: CGFloat = 22
        static let title3: CGFloat = 20
        static let headline: CGFloat = 17
        static let body: CGFloat = 17
        static let callout: CGFloat = 16
        static let subhead: CGFloat = 15
        static let footnote: CGFloat = 13
        static let caption1: CGFloat = 12
        static let caption2: CGFloat = 11
        
        // Font Weights
        static let regular: Font.Weight = .regular
        static let medium: Font.Weight = .medium
        static let semibold: Font.Weight = .semibold
        static let bold: Font.Weight = .bold
    }
}
```

### 3.3 Spacing System

Establish consistent spacing using a scale:

```swift
enum DesignTokens {
    enum Spacing {
        static let xs: CGFloat = 4
        static let sm: CGFloat = 8
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
        static let xl: CGFloat = 32
        static let xxl: CGFloat = 48
        static let xxxl: CGFloat = 64
    }
}
```

### 3.4 Border Radius & Shadows

```swift
enum DesignTokens {
    enum BorderRadius {
        static let none: CGFloat = 0
        static let sm: CGFloat = 4
        static let md: CGFloat = 8
        static let lg: CGFloat = 12
        static let xl: CGFloat = 16
        static let full: CGFloat = 999
    }
    
    enum Shadow {
        static let sm = (color: Color.black.opacity(0.1), radius: 2, y: 1)
        static let md = (color: Color.black.opacity(0.15), radius: 4, y: 2)
        static let lg = (color: Color.black.opacity(0.2), radius: 8, y: 4)
        static let xl = (color: Color.black.opacity(0.25), radius: 16, y: 8)
    }
}
```

---

## 4) Theme System

### 4.1 Theme Protocol

Create a flexible theme system that supports multiple variants:

```swift
protocol Theme {
    var colors: ColorTheme { get }
    var typography: TypographyTheme { get }
    var spacing: SpacingTheme { get }
    var borderRadius: BorderRadiusTheme { get }
    var shadows: ShadowTheme { get }
}

struct ColorTheme {
    let primary: Color
    let secondary: Color
    let background: Color
    let surface: Color
    let textPrimary: Color
    let textSecondary: Color
    let border: Color
    let success: Color
    let warning: Color
    let error: Color
}

struct TypographyTheme {
    let primaryFont: String
    let secondaryFont: String
    let monoFont: String
}
```

### 4.2 Theme Implementations

```swift
struct LightTheme: Theme {
    let colors = ColorTheme(
        primary: Color("Primary"),
        secondary: Color("Secondary"),
        background: Color("BackgroundLight"),
        surface: Color("SurfaceLight"),
        textPrimary: Color("TextPrimaryLight"),
        textSecondary: Color("TextSecondaryLight"),
        border: Color("BorderLight"),
        success: Color("Success"),
        warning: Color("Warning"),
        error: Color("Error")
    )
    
    let typography = TypographyTheme(
        primaryFont: "SF Pro Display",
        secondaryFont: "SF Pro Text",
        monoFont: "SF Mono"
    )
    
    let spacing = SpacingTheme()
    let borderRadius = BorderRadiusTheme()
    let shadows = ShadowTheme()
}

struct DarkTheme: Theme {
    let colors = ColorTheme(
        primary: Color("Primary"),
        secondary: Color("Secondary"),
        background: Color("BackgroundDark"),
        surface: Color("SurfaceDark"),
        textPrimary: Color("TextPrimaryDark"),
        textSecondary: Color("TextSecondaryDark"),
        border: Color("BorderDark"),
        success: Color("Success"),
        warning: Color("Warning"),
        error: Color("Error")
    )
    
    let typography = TypographyTheme(
        primaryFont: "SF Pro Display",
        secondaryFont: "SF Pro Text",
        monoFont: "SF Mono"
    )
    
    let spacing = SpacingTheme()
    let borderRadius = BorderRadiusTheme()
    let shadows = ShadowTheme()
}
```

### 4.3 Theme Environment

```swift
struct ThemeEnvironmentKey: EnvironmentKey {
    static let defaultValue: Theme = LightTheme()
}

extension EnvironmentValues {
    var theme: Theme {
        get { self[ThemeEnvironmentKey.self] }
        set { self[ThemeEnvironmentKey.self] = newValue }
    }
}
```

---

## 5) Base Components

### 5.1 Button Component

Create a comprehensive button system:

```swift
struct DSButton: View {
    enum Style {
        case primary
        case secondary
        case tertiary
        case destructive
        case ghost
    }
    
    enum Size {
        case small
        case medium
        case large
        
        var padding: EdgeInsets {
            switch self {
            case .small: return EdgeInsets(top: 8, leading: 12, bottom: 8, trailing: 12)
            case .medium: return EdgeInsets(top: 12, leading: 16, bottom: 12, trailing: 16)
            case .large: return EdgeInsets(top: 16, leading: 24, bottom: 16, trailing: 24)
            }
        }
        
        var font: Font {
            switch self {
            case .small: return .system(size: 14, weight: .medium)
            case .medium: return .system(size: 16, weight: .medium)
            case .large: return .system(size: 18, weight: .semibold)
            }
        }
    }
    
    let title: String
    let style: Style
    let size: Size
    let isEnabled: Bool
    let isLoading: Bool
    let action: () -> Void
    
    init(
        _ title: String,
        style: Style = .primary,
        size: Size = .medium,
        isEnabled: Bool = true,
        isLoading: Bool = false,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.style = style
        self.size = size
        self.isEnabled = isEnabled
        self.isLoading = isLoading
        self.action = action
    }
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: DesignTokens.Spacing.sm) {
                if isLoading {
                    ProgressView()
                        .scaleEffect(0.8)
                        .progressViewStyle(CircularProgressViewStyle(tint: textColor))
                }
                
                Text(title)
                    .font(size.font)
                    .foregroundColor(textColor)
            }
            .padding(size.padding)
            .frame(maxWidth: .infinity)
            .background(backgroundColor)
            .overlay(
                RoundedRectangle(cornerRadius: DesignTokens.BorderRadius.md)
                    .stroke(borderColor, lineWidth: borderWidth)
            )
            .clipShape(RoundedRectangle(cornerRadius: DesignTokens.BorderRadius.md))
        }
        .disabled(!isEnabled || isLoading)
        .opacity(isEnabled ? 1.0 : 0.6)
    }
    
    @Environment(\.theme) private var theme
    
    private var backgroundColor: Color {
        switch style {
        case .primary: return theme.colors.primary
        case .secondary: return theme.colors.surface
        case .tertiary: return Color.clear
        case .destructive: return theme.colors.error
        case .ghost: return Color.clear
        }
    }
    
    private var textColor: Color {
        switch style {
        case .primary: return Color.white
        case .secondary: return theme.colors.textPrimary
        case .tertiary: return theme.colors.primary
        case .destructive: return Color.white
        case .ghost: return theme.colors.textPrimary
        }
    }
    
    private var borderColor: Color {
        switch style {
        case .primary, .destructive: return Color.clear
        case .secondary: return theme.colors.border
        case .tertiary: return theme.colors.primary
        case .ghost: return Color.clear
        }
    }
    
    private var borderWidth: CGFloat {
        switch style {
        case .primary, .destructive, .ghost: return 0
        case .secondary, .tertiary: return 1
        }
    }
}
```

### 5.2 Input Component

```swift
struct DSInput: View {
    enum Style {
        case standard
        case filled
        case outlined
    }
    
    let title: String?
    let placeholder: String
    let text: Binding<String>
    let style: Style
    let isSecure: Bool
    let errorMessage: String?
    let isEnabled: Bool
    
    init(
        title: String? = nil,
        placeholder: String = "",
        text: Binding<String>,
        style: Style = .standard,
        isSecure: Bool = false,
        errorMessage: String? = nil,
        isEnabled: Bool = true
    ) {
        self.title = title
        self.placeholder = placeholder
        self.text = text
        self.style = style
        self.isSecure = isSecure
        self.errorMessage = errorMessage
        self.isEnabled = isEnabled
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: DesignTokens.Spacing.xs) {
            if let title = title {
                Text(title)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(theme.colors.textPrimary)
            }
            
            Group {
                if isSecure {
                    SecureField(placeholder, text: text)
                } else {
                    TextField(placeholder, text: text)
                }
            }
            .font(.system(size: 16))
            .foregroundColor(theme.colors.textPrimary)
            .padding(DesignTokens.Spacing.md)
            .background(backgroundColor)
            .overlay(
                RoundedRectangle(cornerRadius: DesignTokens.BorderRadius.md)
                    .stroke(borderColor, lineWidth: borderWidth)
            )
            .clipShape(RoundedRectangle(cornerRadius: DesignTokens.BorderRadius.md))
            .disabled(!isEnabled)
            
            if let errorMessage = errorMessage {
                Text(errorMessage)
                    .font(.system(size: 12))
                    .foregroundColor(theme.colors.error)
            }
        }
    }
    
    @Environment(\.theme) private var theme
    
    private var backgroundColor: Color {
        switch style {
        case .standard: return theme.colors.surface
        case .filled: return theme.colors.background
        case .outlined: return Color.clear
        }
    }
    
    private var borderColor: Color {
        if let _ = errorMessage {
            return theme.colors.error
        }
        
        switch style {
        case .standard: return theme.colors.border
        case .filled: return theme.colors.border
        case .outlined: return theme.colors.border
        }
    }
    
    private var borderWidth: CGFloat {
        switch style {
        case .standard, .filled: return 1
        case .outlined: return 2
        }
    }
}
```

### 5.3 Card Component

```swift
struct DSCard<Content: View>: View {
    let content: Content
    let padding: EdgeInsets
    let cornerRadius: CGFloat
    let shadow: ShadowStyle
    let backgroundColor: Color?
    
    enum ShadowStyle {
        case none
        case small
        case medium
        case large
    }
    
    init(
        padding: EdgeInsets = EdgeInsets(all: DesignTokens.Spacing.md),
        cornerRadius: CGFloat = DesignTokens.BorderRadius.md,
        shadow: ShadowStyle = .medium,
        backgroundColor: Color? = nil,
        @ViewBuilder content: () -> Content
    ) {
        self.content = content()
        self.padding = padding
        self.cornerRadius = cornerRadius
        self.shadow = shadow
        self.backgroundColor = backgroundColor
    }
    
    var body: some View {
        content
            .padding(padding)
            .background(backgroundColor ?? theme.colors.surface)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
            .shadow(
                color: shadowColor,
                radius: shadowRadius,
                x: 0,
                y: shadowY
            )
    }
    
    @Environment(\.theme) private var theme
    
    private var shadowColor: Color {
        switch shadow {
        case .none: return Color.clear
        case .small: return DesignTokens.Shadow.sm.color
        case .medium: return DesignTokens.Shadow.md.color
        case .large: return DesignTokens.Shadow.lg.color
        }
    }
    
    private var shadowRadius: CGFloat {
        switch shadow {
        case .none: return 0
        case .small: return DesignTokens.Shadow.sm.radius
        case .medium: return DesignTokens.Shadow.md.radius
        case .large: return DesignTokens.Shadow.lg.radius
        }
    }
    
    private var shadowY: CGFloat {
        switch shadow {
        case .none: return 0
        case .small: return DesignTokens.Shadow.sm.y
        case .medium: return DesignTokens.Shadow.md.y
        case .large: return DesignTokens.Shadow.lg.y
        }
    }
}
```

---

## 6) Composite Components

### 6.1 Search Bar

```swift
struct DSSearchBar: View {
    @Binding var searchText: String
    let placeholder: String
    let onSearchButtonClicked: (() -> Void)?
    
    init(
        searchText: Binding<String>,
        placeholder: String = "Search...",
        onSearchButtonClicked: (() -> Void)? = nil
    ) {
        self._searchText = searchText
        self.placeholder = placeholder
        self.onSearchButtonClicked = onSearchButtonClicked
    }
    
    var body: some View {
        HStack(spacing: DesignTokens.Spacing.sm) {
            Image(systemName: "magnifyingglass")
                .foregroundColor(theme.colors.textSecondary)
            
            TextField(placeholder, text: $searchText)
                .font(.system(size: 16))
                .foregroundColor(theme.colors.textPrimary)
                .onSubmit {
                    onSearchButtonClicked?()
                }
            
            if !searchText.isEmpty {
                Button(action: { searchText = "" }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(theme.colors.textSecondary)
                }
            }
        }
        .padding(DesignTokens.Spacing.md)
        .background(theme.colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: DesignTokens.BorderRadius.md))
        .overlay(
            RoundedRectangle(cornerRadius: DesignTokens.BorderRadius.md)
                .stroke(theme.colors.border, lineWidth: 1)
        )
    }
    
    @Environment(\.theme) private var theme
}
```

### 6.2 User Card

```swift
struct DSUserCard: View {
    let user: User
    let onTap: (() -> Void)?
    
    init(user: User, onTap: (() -> Void)? = nil) {
        self.user = user
        self.onTap = onTap
    }
    
    var body: some View {
        DSCard {
            HStack(spacing: DesignTokens.Spacing.md) {
                AsyncImage(url: user.avatarURL) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                } placeholder: {
                    Circle()
                        .fill(theme.colors.border)
                        .overlay(
                            Image(systemName: "person.fill")
                                .foregroundColor(theme.colors.textSecondary)
                        )
                }
                .frame(width: 48, height: 48)
                .clipShape(Circle())
                
                VStack(alignment: .leading, spacing: DesignTokens.Spacing.xs) {
                    Text(user.displayName)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(theme.colors.textPrimary)
                    
                    Text(user.email)
                        .font(.system(size: 14))
                        .foregroundColor(theme.colors.textSecondary)
                }
                
                Spacer()
                
                if let onTap = onTap {
                    Image(systemName: "chevron.right")
                        .foregroundColor(theme.colors.textSecondary)
                        .font(.system(size: 12, weight: .medium))
                }
            }
        }
        .onTapGesture {
            onTap?()
        }
    }
    
    @Environment(\.theme) private var theme
}
```

---

## 7) Layout Components

### 7.1 Container

```swift
struct DSContainer<Content: View>: View {
    let content: Content
    let maxWidth: CGFloat?
    let alignment: Alignment
    let padding: EdgeInsets
    
    init(
        maxWidth: CGFloat? = nil,
        alignment: Alignment = .center,
        padding: EdgeInsets = EdgeInsets(horizontal: DesignTokens.Spacing.md),
        @ViewBuilder content: () -> Content
    ) {
        self.content = content()
        self.maxWidth = maxWidth
        self.alignment = alignment
        self.padding = padding
    }
    
    var body: some View {
        content
            .frame(maxWidth: maxWidth, alignment: alignment)
            .padding(padding)
    }
}
```

### 7.2 Grid

```swift
struct DSGrid<Item: Identifiable, ItemView: View>: View {
    let items: [Item]
    let columns: Int
    let spacing: CGFloat
    let itemBuilder: (Item) -> ItemView
    
    init(
        items: [Item],
        columns: Int = 2,
        spacing: CGFloat = DesignTokens.Spacing.md,
        @ViewBuilder itemBuilder: @escaping (Item) -> ItemView
    ) {
        self.items = items
        self.columns = columns
        self.spacing = spacing
        self.itemBuilder = itemBuilder
    }
    
    var body: some View {
        LazyVGrid(
            columns: Array(repeating: GridItem(.flexible(), spacing: spacing), count: columns),
            spacing: spacing
        ) {
            ForEach(items) { item in
                itemBuilder(item)
            }
        }
    }
}
```

---

## 8) Implementation Strategy

### 8.1 Phase 1: Foundation
1. Create design tokens (colors, typography, spacing)
2. Implement theme system
3. Set up theme environment

### 8.2 Phase 2: Base Components
1. Build core components (Button, Input, Card)
2. Add comprehensive styling options
3. Ensure accessibility compliance

### 8.3 Phase 3: Composite Components
1. Create specialized components using base components
2. Add domain-specific components
3. Implement complex interaction patterns

### 8.4 Phase 4: Layout System
1. Build layout components
2. Create responsive grid system
3. Implement navigation components

---

## 9) Best Practices

### 9.1 Component Design
- **Single Responsibility**: Each component has one clear purpose
- **Composable**: Components can be combined to create more complex UI
- **Configurable**: Use enums and parameters for different variants
- **Accessible**: Include accessibility features by default
- **Testable**: Components should be easy to test in isolation

### 9.1.1 View Responsibilities in the Design System
- Design system components are presentation-only; they must not perform business logic.
- No data fetching, persistence, or domain validation inside components.
- Components accept presentation-ready inputs and expose callbacks for user intents.
- State inside components is limited to UI concerns (focus, hover, loading indicators).
- Domain logic belongs to feature `ViewModel`/reducer layers or coordinators.

### 9.2 Naming Conventions
- Prefix all design system components with `DS` (Design System)
- Use descriptive names: `DSButton`, `DSInput`, `DSCard`
- Group related components: `DSButton.Style`, `DSInput.Style`

### 9.3 Documentation
- Document all public APIs with DocC comments
- Include usage examples in documentation
- Provide preview variants for different states

### 9.4 Testing
- Create snapshot tests for all components
- Test different variants and states
- Include accessibility testing

---

## 10) Usage Examples

### 10.1 Basic Usage

```swift
struct ExampleView: View {
    @State private var searchText = ""
    @State private var username = ""
    
    var body: some View {
        VStack(spacing: DesignTokens.Spacing.lg) {
            DSSearchBar(searchText: $searchText)
            
            DSInput(
                title: "Username",
                placeholder: "Enter your username",
                text: $username
            )
            
            HStack(spacing: DesignTokens.Spacing.md) {
                DSButton("Cancel", style: .secondary) {
                    // Cancel action
                }
                
                DSButton("Save", style: .primary) {
                    // Save action
                }
            }
        }
        .padding()
    }
}
```

### 10.2 Theme Usage

```swift
struct AppView: View {
    @State private var isDarkMode = false
    
    var body: some View {
        VStack {
            // Your app content
        }
        .environment(\.theme, isDarkMode ? DarkTheme() : LightTheme())
    }
}
```

---

## 11) Migration Strategy

### 11.1 Existing Projects
1. **Audit**: Identify all hardcoded colors, fonts, and spacing
2. **Extract**: Move hardcoded values to design tokens
3. **Replace**: Gradually replace custom components with design system components
4. **Test**: Ensure visual consistency after migration

### 11.2 New Projects
1. **Start Early**: Implement design system before any feature development
2. **Iterate**: Refine components based on actual usage
3. **Document**: Keep documentation up to date as system evolves

---

## 12) Maintenance

### 12.1 Versioning
- Use semantic versioning for design system changes
- Document breaking changes clearly
- Provide migration guides for major updates

### 12.2 Updates
- Regular reviews of component usage
- Performance optimization
- Accessibility improvements
- New component additions based on needs

---

**Remember**: A well-designed design system is an investment that pays dividends in development speed, consistency, and maintainability. Start with the foundation and build up systematically.
