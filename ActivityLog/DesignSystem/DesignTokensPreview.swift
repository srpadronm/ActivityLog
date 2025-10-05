import SwiftUI

/// Quick-look preview that visualizes typography and spacing tokens across Dynamic Type sizes.
struct DesignTokensPreview: View {
    private struct TypographyRow: View {
        let style: DesignTokens.Typography.Style

        var body: some View {
            VStack(alignment: .leading, spacing: DesignTokens.Spacing.xxs) {
                Text(title(for: style))
                    .font(.design(style))
                Text(description(for: style))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding(.vertical, DesignTokens.Spacing.xs)
        }

        private func title(for style: DesignTokens.Typography.Style) -> String {
            switch style {
            case .display: return "Display"
            case .headline: return "Headline"
            case .title: return "Title"
            case .titleEmphasis: return "Title Emphasis"
            case .body: return "Body"
            case .bodyEmphasis: return "Body Emphasis"
            case .label: return "Label"
            case .caption: return "Caption"
            case .captionEmphasis: return "Caption Emphasis"
            case .micro: return "Micro"
            }
        }

        private func description(for style: DesignTokens.Typography.Style) -> String {
            "Sample copy styled with the \(title(for: style)) token."
        }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: DesignTokens.Spacing.lg) {
                typographySection
                spacingSection
            }
            .padding(DesignTokens.Spacing.lg)
        }
        .background(Color(.systemGroupedBackground))
    }

    private var typographySection: some View {
        VStack(alignment: .leading, spacing: DesignTokens.Spacing.sm) {
            Text("Typography")
                .font(.design(.headline))
            VStack(alignment: .leading, spacing: DesignTokens.Spacing.xs) {
                ForEach(DesignTokens.Typography.Style.allCases, id: \.self) { style in
                    TypographyRow(style: style)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color(.secondarySystemGroupedBackground))
                        )
                        .padding(.horizontal, DesignTokens.Spacing.xxxs)
                }
            }
        }
    }

    private var spacingSection: some View {
        VStack(alignment: .leading, spacing: DesignTokens.Spacing.sm) {
            Text("Spacing")
                .font(.design(.headline))
            ForEach(spacingEntries, id: \.token) { entry in
                HStack(spacing: DesignTokens.Spacing.sm) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(.tint)
                        .frame(width: entry.value, height: 8)
                    Text("\(entry.token) · \(Int(entry.value))pt")
                        .font(.design(.body))
                }
            }
        }
    }

    private var spacingEntries: [(token: String, value: CGFloat)] {
        [
            ("xxxs", DesignTokens.Spacing.xxxs),
            ("xxs", DesignTokens.Spacing.xxs),
            ("xs", DesignTokens.Spacing.xs),
            ("sm", DesignTokens.Spacing.sm),
            ("md", DesignTokens.Spacing.md),
            ("lg", DesignTokens.Spacing.lg),
            ("xl", DesignTokens.Spacing.xl),
            ("xxl", DesignTokens.Spacing.xxl),
            ("xxxl", DesignTokens.Spacing.xxxl)
        ]
    }
}

#if DEBUG
#Preview("Design Tokens – Default") {
    DesignTokensPreview()
}

#Preview("Design Tokens – Accessibility") {
    DesignTokensPreview()
        .dynamicTypeSize(.accessibility3)
}
#endif
