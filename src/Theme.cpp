#include "Theme.h"

Theme::Theme(QObject *parent)
    : QObject(parent)
    , m_currentTheme("Cozy")
{
    initThemes();
}

void Theme::initThemes()
{
    // === Cozy (default warm dark) ===
    ThemeColors cozy;
    cozy.canvasBg       = QColor("#141218");
    cozy.panelStep1     = QColor("#1c1a22");
    cozy.panelStep2     = QColor("#24222c");
    cozy.panelStep3     = QColor("#2c2a36");
    cozy.panelStep4     = QColor("#343240");
    cozy.accentPrimary  = QColor("#7cb8a0");
    cozy.accentSecondary= QColor("#a8a0d0");
    cozy.accentWarm     = QColor("#c4a882");
    cozy.accentRain     = QColor("#7ec8e3");
    cozy.accentDanger   = QColor("#c07070");
    cozy.textPrimary    = QColor("#e8e4f0");
    cozy.textSecondary  = QColor("#9a96a8");
    cozy.textTertiary   = QColor("#6a667a");
    cozy.borderSubtle   = QColor::fromRgba(qRgba(255,255,255,10));
    cozy.borderDefault  = QColor::fromRgba(qRgba(255,255,255,20));
    cozy.borderActive   = QColor::fromRgba(qRgba(255,255,255,36));
    m_themes["Cozy"] = cozy;

    // === Mica Alt (blue-tinted, like Windows Mica) ===
    ThemeColors mica;
    mica.canvasBg       = QColor("#0a0e14");
    mica.panelStep1     = QColor("#111620");
    mica.panelStep2     = QColor("#181e2a");
    mica.panelStep3     = QColor("#1f2636");
    mica.panelStep4     = QColor("#262e42");
    mica.accentPrimary  = QColor("#60a5fa");
    mica.accentSecondary= QColor("#a78bfa");
    mica.accentWarm     = QColor("#fbbf24");
    mica.accentRain     = QColor("#38bdf8");
    mica.accentDanger   = QColor("#f87171");
    mica.textPrimary    = QColor("#e2e8f0");
    mica.textSecondary  = QColor("#94a3b8");
    mica.textTertiary   = QColor("#64748b");
    mica.borderSubtle   = QColor::fromRgba(qRgba(96,165,250,8));
    mica.borderDefault  = QColor::fromRgba(qRgba(96,165,250,18));
    mica.borderActive   = QColor::fromRgba(qRgba(96,165,250,40));
    m_themes["Mica Alt"] = mica;

    // === Blackout (pure dark, OLED-friendly) ===
    ThemeColors blackout;
    blackout.canvasBg       = QColor("#000000");
    blackout.panelStep1     = QColor("#080808");
    blackout.panelStep2     = QColor("#101010");
    blackout.panelStep3     = QColor("#181818");
    blackout.panelStep4     = QColor("#222222");
    blackout.accentPrimary  = QColor("#4ade80");
    blackout.accentSecondary= QColor("#c084fc");
    blackout.accentWarm     = QColor("#fb923c");
    blackout.accentRain     = QColor("#22d3ee");
    blackout.accentDanger   = QColor("#ef4444");
    blackout.textPrimary    = QColor("#f5f5f5");
    blackout.textSecondary  = QColor("#a3a3a3");
    blackout.textTertiary   = QColor("#737373");
    blackout.borderSubtle   = QColor::fromRgba(qRgba(255,255,255,6));
    blackout.borderDefault  = QColor::fromRgba(qRgba(255,255,255,14));
    blackout.borderActive   = QColor::fromRgba(qRgba(255,255,255,30));
    m_themes["Blackout"] = blackout;

    // === RGB (vibrant neon gaming) ===
    ThemeColors rgb;
    rgb.canvasBg       = QColor("#0d0015");
    rgb.panelStep1     = QColor("#12001f");
    rgb.panelStep2     = QColor("#1a002b");
    rgb.panelStep3     = QColor("#220038");
    rgb.panelStep4     = QColor("#2a0046");
    rgb.accentPrimary  = QColor("#ff00ff");
    rgb.accentSecondary= QColor("#00ffff");
    rgb.accentWarm     = QColor("#ffff00");
    rgb.accentRain     = QColor("#ff4488");
    rgb.accentDanger   = QColor("#ff0044");
    rgb.textPrimary    = QColor("#f0e6ff");
    rgb.textSecondary  = QColor("#b8a0d8");
    rgb.textTertiary   = QColor("#8060a8");
    rgb.borderSubtle   = QColor::fromRgba(qRgba(255,0,255,10));
    rgb.borderDefault  = QColor::fromRgba(qRgba(255,0,255,25));
    rgb.borderActive   = QColor::fromRgba(qRgba(255,0,255,50));
    m_themes["RGB"] = rgb;
}

QString Theme::currentTheme() const { return m_currentTheme; }

void Theme::setCurrentTheme(const QString &name)
{
    if (!m_themes.contains(name) || name == m_currentTheme)
        return;
    m_currentTheme = name;
    emit themeChanged();
    emit colorsChanged();
}

QStringList Theme::availableThemes() const { return m_themes.keys(); }
bool Theme::isRgbMode() const { return m_currentTheme == "RGB"; }

// Helpers to get current theme colors
#define CURRENT m_themes[m_currentTheme]

QColor Theme::canvasBg() const       { return CURRENT.canvasBg; }
QColor Theme::panelStep1() const     { return CURRENT.panelStep1; }
QColor Theme::panelStep2() const     { return CURRENT.panelStep2; }
QColor Theme::panelStep3() const     { return CURRENT.panelStep3; }
QColor Theme::panelStep4() const     { return CURRENT.panelStep4; }
QColor Theme::accentPrimary() const  { return CURRENT.accentPrimary; }
QColor Theme::accentSecondary() const{ return CURRENT.accentSecondary; }
QColor Theme::accentWarm() const     { return CURRENT.accentWarm; }
QColor Theme::accentRain() const     { return CURRENT.accentRain; }
QColor Theme::accentDanger() const   { return CURRENT.accentDanger; }
QColor Theme::textPrimary() const    { return CURRENT.textPrimary; }
QColor Theme::textSecondary() const  { return CURRENT.textSecondary; }
QColor Theme::textTertiary() const   { return CURRENT.textTertiary; }
QColor Theme::borderSubtle() const   { return CURRENT.borderSubtle; }
QColor Theme::borderDefault() const  { return CURRENT.borderDefault; }
QColor Theme::borderActive() const   { return CURRENT.borderActive; }

#undef CURRENT
