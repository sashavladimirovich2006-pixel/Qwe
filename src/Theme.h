#ifndef THEME_H
#define THEME_H

#include <QObject>
#include <QColor>
#include <QQmlEngine>
#include <QMap>
#include <QString>

class Theme : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

    Q_PROPERTY(QString currentTheme READ currentTheme WRITE setCurrentTheme NOTIFY themeChanged)
    Q_PROPERTY(QStringList availableThemes READ availableThemes CONSTANT)

    // Surface colors
    Q_PROPERTY(QColor canvasBg READ canvasBg NOTIFY colorsChanged)
    Q_PROPERTY(QColor panelStep1 READ panelStep1 NOTIFY colorsChanged)
    Q_PROPERTY(QColor panelStep2 READ panelStep2 NOTIFY colorsChanged)
    Q_PROPERTY(QColor panelStep3 READ panelStep3 NOTIFY colorsChanged)
    Q_PROPERTY(QColor panelStep4 READ panelStep4 NOTIFY colorsChanged)

    // Accent colors
    Q_PROPERTY(QColor accentPrimary READ accentPrimary NOTIFY colorsChanged)
    Q_PROPERTY(QColor accentSecondary READ accentSecondary NOTIFY colorsChanged)
    Q_PROPERTY(QColor accentWarm READ accentWarm NOTIFY colorsChanged)
    Q_PROPERTY(QColor accentRain READ accentRain NOTIFY colorsChanged)
    Q_PROPERTY(QColor accentDanger READ accentDanger NOTIFY colorsChanged)

    // Text colors
    Q_PROPERTY(QColor textPrimary READ textPrimary NOTIFY colorsChanged)
    Q_PROPERTY(QColor textSecondary READ textSecondary NOTIFY colorsChanged)
    Q_PROPERTY(QColor textTertiary READ textTertiary NOTIFY colorsChanged)

    // Borders
    Q_PROPERTY(QColor borderSubtle READ borderSubtle NOTIFY colorsChanged)
    Q_PROPERTY(QColor borderDefault READ borderDefault NOTIFY colorsChanged)
    Q_PROPERTY(QColor borderActive READ borderActive NOTIFY colorsChanged)

    // Spacing
    Q_PROPERTY(int spaceXs READ spaceXs CONSTANT)
    Q_PROPERTY(int spaceSm READ spaceSm CONSTANT)
    Q_PROPERTY(int spaceMd READ spaceMd CONSTANT)
    Q_PROPERTY(int spaceLg READ spaceLg CONSTANT)
    Q_PROPERTY(int spaceXl READ spaceXl CONSTANT)
    Q_PROPERTY(int spaceXxl READ spaceXxl CONSTANT)

    // Radius
    Q_PROPERTY(int radiusSm READ radiusSm CONSTANT)
    Q_PROPERTY(int radiusMd READ radiusMd CONSTANT)
    Q_PROPERTY(int radiusLg READ radiusLg CONSTANT)
    Q_PROPERTY(int radiusXl READ radiusXl CONSTANT)
    Q_PROPERTY(int radiusFull READ radiusFull CONSTANT)

    // Animation
    Q_PROPERTY(int animHover READ animHover CONSTANT)
    Q_PROPERTY(int animToggle READ animToggle CONSTANT)
    Q_PROPERTY(int animConfirm READ animConfirm CONSTANT)

    // Typography
    Q_PROPERTY(QString fontFamily READ fontFamily CONSTANT)
    Q_PROPERTY(int fontSizeXs READ fontSizeXs CONSTANT)
    Q_PROPERTY(int fontSizeSm READ fontSizeSm CONSTANT)
    Q_PROPERTY(int fontSizeMd READ fontSizeMd CONSTANT)
    Q_PROPERTY(int fontSizeLg READ fontSizeLg CONSTANT)
    Q_PROPERTY(int fontSizeXl READ fontSizeXl CONSTANT)
    Q_PROPERTY(int fontSizeXxl READ fontSizeXxl CONSTANT)
    Q_PROPERTY(int fontSizeHero READ fontSizeHero CONSTANT)

    // RGB mode
    Q_PROPERTY(bool isRgbMode READ isRgbMode NOTIFY colorsChanged)

public:
    explicit Theme(QObject *parent = nullptr);
    ~Theme() override = default;

    static Theme *create(QQmlEngine *, QJSEngine *) {
        auto *t = new Theme();
        QQmlEngine::setObjectOwnership(t, QQmlEngine::CppOwnership);
        return t;
    }

    QString currentTheme() const;
    void setCurrentTheme(const QString &name);
    QStringList availableThemes() const;
    bool isRgbMode() const;

    // Surface getters
    QColor canvasBg() const;
    QColor panelStep1() const;
    QColor panelStep2() const;
    QColor panelStep3() const;
    QColor panelStep4() const;

    QColor accentPrimary() const;
    QColor accentSecondary() const;
    QColor accentWarm() const;
    QColor accentRain() const;
    QColor accentDanger() const;

    QColor textPrimary() const;
    QColor textSecondary() const;
    QColor textTertiary() const;

    QColor borderSubtle() const;
    QColor borderDefault() const;
    QColor borderActive() const;

    int spaceXs() const { return 4; }
    int spaceSm() const { return 8; }
    int spaceMd() const { return 16; }
    int spaceLg() const { return 24; }
    int spaceXl() const { return 32; }
    int spaceXxl() const { return 48; }

    int radiusSm() const { return 8; }
    int radiusMd() const { return 12; }
    int radiusLg() const { return 16; }
    int radiusXl() const { return 24; }
    int radiusFull() const { return 9999; }

    int animHover() const { return 200; }
    int animToggle() const { return 400; }
    int animConfirm() const { return 600; }

    QString fontFamily() const { return "Segoe UI"; }
    int fontSizeXs() const { return 11; }
    int fontSizeSm() const { return 13; }
    int fontSizeMd() const { return 15; }
    int fontSizeLg() const { return 18; }
    int fontSizeXl() const { return 22; }
    int fontSizeXxl() const { return 28; }
    int fontSizeHero() const { return 36; }

signals:
    void themeChanged();
    void colorsChanged();

private:
    struct ThemeColors {
        QColor canvasBg, panelStep1, panelStep2, panelStep3, panelStep4;
        QColor accentPrimary, accentSecondary, accentWarm, accentRain, accentDanger;
        QColor textPrimary, textSecondary, textTertiary;
        QColor borderSubtle, borderDefault, borderActive;
    };

    void initThemes();

    QMap<QString, ThemeColors> m_themes;
    QString m_currentTheme;
};

#endif
