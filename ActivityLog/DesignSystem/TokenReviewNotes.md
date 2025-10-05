# Token Review Notes

Prepared for the ActivityLog design/engineering sync.

## Decisions to Validate

1. SF Pro Rounded for display/headline tiers, SF Pro Text for body and below.
2. Retain 12 pt (`sm`) and 20 pt (`lg`) spacing steps to match Today tab cards.
3. Typography emphasis variants (titleEmphasis, bodyEmphasis, captionEmphasis) expose weight changes only—no size increase.
4. Micro token is optional; confirm whether recents metadata requires 11 pt text or if caption covers all cases.

## Open Questions

- Should label token adopt medium or semibold weight for tap targets?
- Do we need an accessibility-specific spacing override for compact layouts?
- Are there edge cases requiring larger than `.accessibility3` typography previews?

## Next Steps

- Share `DesignTokensPreview` screenshots covering default and accessibility dynamic type sizes.
- Collect async feedback in the design system channel before merging downstream feature work.
- Incorporate sign-off responses into doc comments once approved.
