pragma Singleton
import QtQuick

QtObject {
    // === Luminance Stacking: Cozy Dark Surface Ladder ===
    readonly property color canvasBg: "#141218"
    readonly property color panelStep1: "#1c1a22"
    readonly property color panelStep2: "#24222c"
    readonly property color panelStep3: "#2c2a36"
    readonly property color panelStep4: "#343240"

    // === Accent Colors ===
    readonly property color accentPrimary: "#7cb8a0"
    readonly property color accentSecondary: "#a8a0d0"
    readonly property color accentWarm: "#c4a882"
    readonly property color accentRain: "#7ec8e3"
    readonly property color accentDanger: "#c07070"

    // === Text Colors ===
    readonly property color textPrimary: "#e8e4f0"
    readonly property color textSecondary: "#9a96a8"
    readonly property color textTertiary: "#6a667a"

    // === Borders (semi-transparent white, as per "Borders as Light") ===
    readonly property color borderSubtle: Qt.rgba(1, 1, 1, 0.04)
    readonly property color borderDefault: Qt.rgba(1, 1, 1, 0.08)
    readonly property color borderActive: Qt.rgba(1, 1, 1, 0.14)

    // === Spacing Tokens ===
    readonly property int spaceXs: 4
    readonly property int spaceSm: 8
    readonly property int spaceMd: 16
    readonly property int spaceLg: 24
    readonly property int spaceXl: 32
    readonly property int spaceXxl: 48

    // === Radius Tokens ===
    readonly property int radiusSm: 8
    readonly property int radiusMd: 12
    readonly property int radiusLg: 16
    readonly property int radiusXl: 24
    readonly property int radiusFull: 9999

    // === Animation Durations (Saaffer's micro-interaction timings) ===
    readonly property int animHover: 200
    readonly property int animToggle: 400
    readonly property int animConfirm: 600

    // === Typography ===
    readonly property string fontFamily: "Segoe UI"
    readonly property int fontSizeXs: 11
    readonly property int fontSizeSm: 13
    readonly property int fontSizeMd: 15
    readonly property int fontSizeLg: 18
    readonly property int fontSizeXl: 22
    readonly property int fontSizeXxl: 28
    readonly property int fontSizeHero: 36
}
