//
//  ContentView.swift
//  ActivityLog
//
//  Created by Sergio Padron on 05/10/2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: DesignTokens.Spacing.lg) {
            VStack(spacing: DesignTokens.Spacing.sm) {
                Text("ActivityLog")
                    .font(.design(.headline))
                Text("Design tokens are ready for the Today tab.")
                    .font(.design(.body))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, DesignTokens.Spacing.sm)
            }

            VStack(alignment: .leading, spacing: DesignTokens.Spacing.sm) {
                Text("Spacing Scale")
                    .font(.design(.titleEmphasis))
                HStack(alignment: .firstTextBaseline, spacing: DesignTokens.Spacing.lg) {
                    scaleSample(label: "xs", value: DesignTokens.Spacing.xs)
                    scaleSample(label: "md", value: DesignTokens.Spacing.md)
                    scaleSample(label: "xl", value: DesignTokens.Spacing.xl)
                }
            }
        }
        .padding(DesignTokens.Spacing.xl)
    }

    private func scaleSample(label: String, value: CGFloat) -> some View {
        VStack(spacing: DesignTokens.Spacing.xxs) {
            RoundedRectangle(cornerRadius: 4)
                .fill(.tint)
                .frame(width: value, height: 8)
            Text("\(label) · \(Int(value))pt")
                .font(.design(.caption))
                .foregroundStyle(.secondary)
        }
    }
}

#Preview("Default") {
    ContentView()
}

#Preview("Accessibility 3") {
    ContentView()
        .dynamicTypeSize(.accessibility3)
}
