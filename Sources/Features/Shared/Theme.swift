import SwiftUI

/// The design tokens the Pencil designs share.
///
/// Colors come from the design's variables and resolve light and dark from the
/// asset catalog. Guided setup and Settings both read from here, so a rebuild
/// never invents a color, radius, or metric of its own.
enum Theme {
    // MARK: Colors

    /// The window behind a flow's content, and the row surface a keyboard group draws on.
    static let windowBackground = Color("OnboardingBackground")
    /// The Settings content pane behind its groups.
    static let contentBackground = Color("ContentBackground")
    /// The softer surface Guided setup uses behind requirement and preview blocks.
    static let surface = Color("OnboardingSurface")
    static let primary = Color("OnboardingPrimary")
    static let secondary = Color("OnboardingSecondary")
    static let muted = Color("OnboardingMuted")
    static let border = Color("OnboardingBorder")
    static let chip = Color("OnboardingChip")
    static let accent = Color("OnboardingAccent")
    static let button = Color("OnboardingButton")
    static let success = Color("OnboardingSuccess")
    static let successText = Color("OnboardingSuccessText")
    static let textOnAccent = Color.white
    /// The outline of an empty slot and the edge of a neutral swatch.
    static let track = Color("Track")

    enum Menu {
        static let accent = Color.accentColor
        static let activeFill = Color.accentColor.opacity(0.18)
        static let width: CGFloat = 320
        /// One assignment pill, and the unit five visible rows scroll against.
        static let rowHeight: CGFloat = 34
        static let rowSpacing: CGFloat = 2
        static let sectionInset: CGFloat = 6
        /// The horizontal inset the assignment list keeps from the panel edges.
        static let listInset: CGFloat = 8
        static let rowRadius: CGFloat = 12
        static let rowInset: CGFloat = 8
        static let rowGap: CGFloat = 14
        static let statusSize: CGFloat = 14
        static let badgeWidth: CGFloat = 24
        static let badgeHeight: CGFloat = 16
        static let badgeRadius: CGFloat = 4
        static let badgeInset: CGFloat = 4
        /// The single opacity layer a disconnected pill's mark, title, and badge take.
        static let disconnectedOpacity: Double = 0.45
        static let highContrastDisconnectedOpacity: Double = 0.8
    }

    // MARK: Typography

    /// The design's type roles, spelled with the semantic styles their sizes match.
    enum Typography {
        /// `type-headline`, medium: a pane's section title.
        static let sectionTitle = Font.body.weight(.medium)
        /// `type-body`, regular.
        static let body = Font.body
        /// `type-body`, medium: a row title such as a Physical Keyboard Name.
        static let rowTitle = Font.body.weight(.medium)
        /// `type-callout`, regular: explanations, help, and credits.
        static let caption = Font.callout
        /// `type-subheadline`, regular: connection status and folder paths.
        static let subheadline = Font.subheadline
        /// Chip and badge labels.
        static let chip = Font.caption2.weight(.bold)
        /// A layout badge in the External Change Response tiles.
        static let layoutBadge = Font.subheadline.weight(.bold)
        /// The keyboard name under a tile's keyboard symbol.
        static let tileLabel = Font.caption
    }

    /// The External Change Response tiles in Settings › General.
    enum ExternalChangeTiles {
        static let tileSpacing: CGFloat = 14
        static let titleSpacing: CGFloat = 8
        static let artHeight: CGFloat = 92
        static let artRadius: CGFloat = 8
        static let keyboardSpacing: CGFloat = 20
        static let keyboardPartSpacing: CGFloat = 4
        static let selectionWidth: CGFloat = 3
        static let selectionGap: CGFloat = 2
        static let badgeWidth: CGFloat = 26
        static let badgeHeight: CGFloat = 18
        static let badgeInset: CGFloat = 5
        static let badgeRadius: CGFloat = 4
        static let legendSpacing: CGFloat = 12
        static let legendItemSpacing: CGFloat = 5
        static let legendSwatchSize: CGFloat = 10
        static let legendSwatchRadius: CGFloat = 3
    }

    // MARK: Metrics

    enum Metrics {
        /// The fixed size of the Settings content, below the toolbar.
        /// Tall enough for About without scrolling at the default text size.
        static let settingsWindowWidth: CGFloat = 620
        static let settingsWindowHeight: CGFloat = 540
        /// The spacing between the Settings content pane's blocks.
        static let paneSpacing: CGFloat = 20
        /// Row padding for a Settings keyboard row drawn outside a grouped Form, such as a preview.
        /// Settings lists use the platform's own row insets.
        static let settingsKeyboardRowPadding = EdgeInsets(top: 16, leading: 16, bottom: 16, trailing: 16)
        static let onboardingKeyboardRowPadding = EdgeInsets(top: 18, leading: 22, bottom: 18, trailing: 22)
    }
}
