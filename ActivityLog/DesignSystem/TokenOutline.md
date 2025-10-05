# Design Token Outline

## Typography Ramp (Semantic Roles)

| Token | Base Size (pt) | Weight | Line Height | Dynamic Type Strategy |
| --- | --- | --- | --- | --- |
| display | 34 | bold | 40 | `.system(.largeTitle, design: .rounded)` with `.leading(.tight)` |
| headline | 28 | semibold | 34 | `.system(size: 28, weight: .semibold, design: .rounded)` with `.minimumScaleFactor(0.9)` |
| title | 22 | semibold | 28 | `.system(.title2, design: .rounded)` |
| titleEmphasis | 20 | bold | 26 | `.system(size: 20, weight: .bold, design: .rounded)` |
| body | 17 | regular | 24 | `.system(.body, design: .rounded)` |
| bodyEmphasis | 17 | semibold | 24 | `.system(size: 17, weight: .semibold, design: .rounded)` |
| label | 15 | medium | 20 | `.system(.callout)` |
| caption | 13 | regular | 18 | `.system(.caption1)` |
| captionEmphasis | 13 | semibold | 18 | `.system(size: 13, weight: .semibold)` |
| micro | 11 | medium | 14 | `.system(.caption2)` |

- Families: SF Pro Rounded for display/title tiers, SF Pro Text for body/labels, SF Compact for micro if needed.
- Dynamic Type: opt in to `.dynamicTypeSize(...Large ...)` previews; ensure readability up to Accessibility 2.

## Spacing Scale

| Token | Value (pt) | Usage |
| --- | --- | --- |
| xxxs | 2 | Hairline dividers, hairline insets |
| xxs | 4 | Small icon padding |
| xs | 8 | Tight stack spacing |
| sm | 12 | Label to control spacing |
| md | 16 | Standard vertical rhythm |
| lg | 20 | Section padding |
| xl | 24 | Card inset |
| xxl | 32 | Major section padding |
| xxxl | 48 | Page gutters |

**Notes for review:**
- Typography aligns with Today tab hierarchy: display for clock, headline/title for section headers, body/label for activity metadata.
- Spacing scale uses multiples of 4 with select 12/20 pt sizes to match Figma layout rhythm.
- Pending verification with design on SF Rounded adoption for display tiers and whether micro text remains in scope.

Share feedback via design review channel before implementation freeze.
