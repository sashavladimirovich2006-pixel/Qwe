#ifndef THEME_H
#define THEME_H

#include <QObject>
#include <QColor>
#include <QQmlEngine>

class Theme : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

    Q_PROPERTY(QColor canvasBg MEMBER m_canvasBg CONSTANT)
    Q_PROPERTY(QColor panelStep1 MEMBER m_panelStep1 CONSTANT)
    Q_PROPERTY(QColor panelStep2 MEMBER m_panelStep2 CONSTANT)
    Q_PROPERTY(QColor panelStep3 MEMBER m_panelStep3 CONSTANT)
    Q_PROPERTY(QColor panelStep4 MEMBER m_panelStep4 CONSTANT)

    Q_PROPERTY(QColor accentPrimary MEMBER m_accentPrimary CONSTANT)
    Q_PROPERTY(QColor accentSecondary MEMBER m_accentSecondary CONSTANT)
    Q_PROPERTY(QColor accentWarm MEMBER m_accentWarm CONSTANT)
    Q_PROPERTY(QColor accentRain MEMBER m_accentRain CONSTANT)
    Q_PROPERTY(QColor accentDanger MEMBER m_accentDanger CONSTANT)

    Q_PROPERTY(QColor textPrimary MEMBER m_textPrimary CONSTANT)
    Q_PROPERTY(QColor textSecondary MEMBER m_textSecondary CONSTANT)
    Q_PROPERTY(QColor textTertiary MEMBER m_textTertiary CONSTANT)

    Q_PROPERTY(QColor borderSubtle MEMBER m_borderSubtle CONSTANT)
    Q_PROPERTY(QColor borderDefault MEMBER m_borderDefault CONSTANT)
    Q_PROPERTY(QColor borderActive MEMBER m_borderActive CONSTANT)

    Q_PROPERTY(int spaceXs MEMBER m_spaceXs CONSTANT)
    Q_PROPERTY(int spaceSm MEMBER m_spaceSm CONSTANT)
    Q_PROPERTY(int spaceMd MEMBER m_spaceMd CONSTANT)
    Q_PROPERTY(int spaceLg MEMBER m_spaceLg CONSTANT)
    Q_PROPERTY(int spaceXl MEMBER m_spaceXl CONSTANT)
    Q_PROPERTY(int spaceXxl MEMBER m_spaceXxl CONSTANT)

    Q_PROPERTY(int radiusSm MEMBER m_radiusSm CONSTANT)
    Q_PROPERTY(int radiusMd MEMBER m_radiusMd CONSTANT)
    Q_PROPERTY(int radiusLg MEMBER m_radiusLg CONSTANT)
    Q_PROPERTY(int radiusXl MEMBER m_radiusXl CONSTANT)
    Q_PROPERTY(int radiusFull MEMBER m_radiusFull CONSTANT)

    Q_PROPERTY(int animHover MEMBER m_animHover CONSTANT)
    Q_PROPERTY(int animToggle MEMBER m_animToggle CONSTANT)
    Q_PROPERTY(int animConfirm MEMBER m_animConfirm CONSTANT)

    Q_PROPERTY(QString fontFamily MEMBER m_fontFamily CONSTANT)
    Q_PROPERTY(int fontSizeXs MEMBER m_fontSizeXs CONSTANT)
    Q_PROPERTY(int fontSizeSm MEMBER m_fontSizeSm CONSTANT)
    Q_PROPERTY(int fontSizeMd MEMBER m_fontSizeMd CONSTANT)
    Q_PROPERTY(int fontSizeLg MEMBER m_fontSizeLg CONSTANT)
    Q_PROPERTY(int fontSizeXl MEMBER m_fontSizeXl CONSTANT)
    Q_PROPERTY(int fontSizeXxl MEMBER m_fontSizeXxl CONSTANT)
    Q_PROPERTY(int fontSizeHero MEMBER m_fontSizeHero CONSTANT)

public:
    explicit Theme(QObject *parent = nullptr);
    ~Theme() override = default;

    static Theme *create(QQmlEngine *, QJSEngine *) {
        auto *t = new Theme();
        QQmlEngine::setObjectOwnership(t, QQmlEngine::CppOwnership);
        return t;
    }

private:
    QColor m_canvasBg    = QColor("#141218");
    QColor m_panelStep1  = QColor("#1c1a22");
    QColor m_panelStep2  = QColor("#24222c");
    QColor m_panelStep3  = QColor("#2c2a36");
    QColor m_panelStep4  = QColor("#343240");

    QColor m_accentPrimary   = QColor("#7cb8a0");
    QColor m_accentSecondary = QColor("#a8a0d0");
    QColor m_accentWarm      = QColor("#c4a882");
    QColor m_accentRain      = QColor("#7ec8e3");
    QColor m_accentDanger    = QColor("#c07070");

    QColor m_textPrimary   = QColor("#e8e4f0");
    QColor m_textSecondary = QColor("#9a96a8");
    QColor m_textTertiary  = QColor("#6a667a");

    QColor m_borderSubtle  = QColor::fromRgba(qRgba(255, 255, 255, 10));
    QColor m_borderDefault = QColor::fromRgba(qRgba(255, 255, 255, 20));
    QColor m_borderActive  = QColor::fromRgba(qRgba(255, 255, 255, 36));

    int m_spaceXs  = 4;
    int m_spaceSm  = 8;
    int m_spaceMd  = 16;
    int m_spaceLg  = 24;
    int m_spaceXl  = 32;
    int m_spaceXxl = 48;

    int m_radiusSm   = 8;
    int m_radiusMd   = 12;
    int m_radiusLg   = 16;
    int m_radiusXl   = 24;
    int m_radiusFull = 9999;

    int m_animHover   = 200;
    int m_animToggle  = 400;
    int m_animConfirm = 600;

    QString m_fontFamily = "Segoe UI";
    int m_fontSizeXs   = 11;
    int m_fontSizeSm   = 13;
    int m_fontSizeMd   = 15;
    int m_fontSizeLg   = 18;
    int m_fontSizeXl   = 22;
    int m_fontSizeXxl  = 28;
    int m_fontSizeHero = 36;
};

#endif
