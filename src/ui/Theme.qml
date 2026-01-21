pragma Singleton
import QtQuick 2.15

QtObject {
    // Modern dark theme colors
    readonly property color background: "#0a0e1a"
    readonly property color backgroundGradientStart: "#0a0e1a"
    readonly property color backgroundGradientEnd: "#141b2d"

    readonly property color panel: "#1a1f35"
    readonly property color panelLight: "#252b42"
    readonly property color panelHover: "#2d3350"

    readonly property color accent: "#3b82f6"
    readonly property color accentHover: "#60a5fa"
    readonly property color accentDark: "#2563eb"

    readonly property color success: "#10b981"
    readonly property color successLight: "#34d399"
    readonly property color warn: "#f59e0b"
    readonly property color danger: "#ef4444"

    readonly property color textPrimary: "#f1f5f9"
    readonly property color textSecondary: "#94a3b8"
    readonly property color textMuted: "#64748b"

    readonly property color border: "#334155"
    readonly property color borderLight: "#475569"

    // Typography
    readonly property int fontSizeHero: 48
    readonly property int fontSizeH1: 36
    readonly property int fontSizeH2: 28
    readonly property int fontSizeH3: 24
    readonly property int fontSizeBody: 16
    readonly property int fontSizeSmall: 14

    // Spacing
    readonly property int spacing: 16
    readonly property int spacingLarge: 24
    readonly property int spacingXLarge: 32

    // Borders
    readonly property int radiusSmall: 8
    readonly property int radiusMedium: 12
    readonly property int radiusLarge: 16
    readonly property int radiusXLarge: 20
}
