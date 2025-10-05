import SwiftUI
import UIKit

/// Namespace for the ActivityLog design tokens.
enum DesignTokens {
    /// Typography ramp expressed as semantic styles so views avoid hardcoded font sizes.
    enum Typography {
        /// Supported semantic typography styles.
        enum Style: CaseIterable {
            case display
            case headline
            case title
            case titleEmphasis
            case body
            case bodyEmphasis
            case label
            case caption
            case captionEmphasis
            case micro
        }

        /// Returns a SwiftUI `Font` configured for the given typography style.
        static func font(_ style: Style, dynamicTypeSize: DynamicTypeSize = .large) -> Font {
            let descriptor = TypographyDescriptor(style: style)
            return descriptor.font(for: dynamicTypeSize)
        }

        /// Convenience accessors for common typography styles.
        static var display: Font { font(.display) }
        static var headline: Font { font(.headline) }
        static var title: Font { font(.title) }
        static var titleEmphasis: Font { font(.titleEmphasis) }
        static var body: Font { font(.body) }
        static var bodyEmphasis: Font { font(.bodyEmphasis) }
        static var label: Font { font(.label) }
        static var caption: Font { font(.caption) }
        static var captionEmphasis: Font { font(.captionEmphasis) }
        static var micro: Font { font(.micro) }
    }

    /// Spacing scale expressed in multiples of four with a few intentional deviations.
    enum Spacing {
        static let xxxs: CGFloat = 2
        static let xxs: CGFloat = 4
        static let xs: CGFloat = 8
        static let sm: CGFloat = 12
        static let md: CGFloat = 16
        static let lg: CGFloat = 20
        static let xl: CGFloat = 24
        static let xxl: CGFloat = 32
        static let xxxl: CGFloat = 48
    }
}

// MARK: - Internal helpers

private struct TypographyDescriptor {
    let baseSize: CGFloat
    let weight: Font.Weight
    let leading: Font.Leading
    let textStyle: Font.TextStyle
    let uiTextStyle: UIFont.TextStyle
    let design: Font.Design

    init(style: DesignTokens.Typography.Style) {
        switch style {
        case .display:
            baseSize = 34
            weight = .bold
            leading = .tight
            textStyle = .largeTitle
            uiTextStyle = .largeTitle
            design = .rounded
        case .headline:
            baseSize = 28
            weight = .semibold
            leading = .tight
            textStyle = .title
            uiTextStyle = .title1
            design = .rounded
        case .title:
            baseSize = 22
            weight = .semibold
            leading = .standard
            textStyle = .title2
            uiTextStyle = .title2
            design = .rounded
        case .titleEmphasis:
            baseSize = 20
            weight = .bold
            leading = .standard
            textStyle = .title3
            uiTextStyle = .title3
            design = .rounded
        case .body:
            baseSize = 17
            weight = .regular
            leading = .standard
            textStyle = .body
            uiTextStyle = .body
            design = .rounded
        case .bodyEmphasis:
            baseSize = 17
            weight = .semibold
            leading = .standard
            textStyle = .body
            uiTextStyle = .body
            design = .rounded
        case .label:
            baseSize = 15
            weight = .medium
            leading = .standard
            textStyle = .callout
            uiTextStyle = .callout
            design = .rounded
        case .caption:
            baseSize = 13
            weight = .regular
            leading = .standard
            textStyle = .caption
            uiTextStyle = .caption1
            design = .default
        case .captionEmphasis:
            baseSize = 13
            weight = .semibold
            leading = .standard
            textStyle = .caption
            uiTextStyle = .caption1
            design = .default
        case .micro:
            baseSize = 11
            weight = .medium
            leading = .standard
            textStyle = .caption2
            uiTextStyle = .caption2
            design = .default
        }
    }

    func font(for dynamicTypeSize: DynamicTypeSize) -> Font {
        let scaledSize = UIFontMetrics(forTextStyle: uiTextStyle)
            .scaledValue(for: baseSize, compatibleWith: UITraitCollection(preferredContentSizeCategory: dynamicTypeSize.toContentSizeCategory()))
        return Font.system(size: scaledSize, weight: weight, design: design).leading(leading)
    }
}

private extension DynamicTypeSize {
    func toContentSizeCategory() -> UIContentSizeCategory {
        switch self {
        case .xSmall: return .extraSmall
        case .small: return .small
        case .medium: return .medium
        case .large: return .large
        case .xLarge: return .extraLarge
        case .xxLarge: return .extraExtraLarge
        case .xxxLarge: return .extraExtraExtraLarge
        case .accessibility1: return .accessibilityMedium
        case .accessibility2: return .accessibilityLarge
        case .accessibility3: return .accessibilityExtraLarge
        case .accessibility4: return .accessibilityExtraExtraLarge
        case .accessibility5: return .accessibilityExtraExtraExtraLarge
        @unknown default: return .large
        }
    }
}

extension Font {
    /// Access a design-system font by semantic style.
    static func design(_ style: DesignTokens.Typography.Style, dynamicTypeSize: DynamicTypeSize = .large) -> Font {
        DesignTokens.Typography.font(style, dynamicTypeSize: dynamicTypeSize)
    }
}
