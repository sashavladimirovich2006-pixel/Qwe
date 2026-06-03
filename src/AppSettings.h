#ifndef APP_SETTINGS_H
#define APP_SETTINGS_H

#include <QObject>
#include <QSettings>
#include <QQmlEngine>
#include <QStringList>

class AppSettings : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

    Q_PROPERTY(qreal volume READ volume WRITE setVolume NOTIFY volumeChanged)
    Q_PROPERTY(bool isMuted READ isMuted WRITE setIsMuted NOTIFY mutedChanged)
    Q_PROPERTY(bool isLooping READ isLooping WRITE setIsLooping NOTIFY loopingChanged)
    Q_PROPERTY(QString currentTheme READ currentTheme WRITE setCurrentTheme NOTIFY currentThemeChanged)
    Q_PROPERTY(QStringList lastPlaylist READ lastPlaylist WRITE setLastPlaylist NOTIFY lastPlaylistChanged)
    Q_PROPERTY(int lastPlaylistIndex READ lastPlaylistIndex WRITE setLastPlaylistIndex NOTIFY lastPlaylistIndexChanged)
    Q_PROPERTY(qint64 lastPosition READ lastPosition WRITE setLastPosition NOTIFY lastPositionChanged)
    Q_PROPERTY(bool showPlaylist READ showPlaylist WRITE setShowPlaylist NOTIFY showPlaylistChanged)
    Q_PROPERTY(bool showSleepTimer READ showSleepTimer WRITE setShowSleepTimer NOTIFY showSleepTimerChanged)
    Q_PROPERTY(int windowWidth READ windowWidth WRITE setWindowWidth NOTIFY windowSizeChanged)
    Q_PROPERTY(int windowHeight READ windowHeight WRITE setWindowHeight NOTIFY windowSizeChanged)

public:
    explicit AppSettings(QObject *parent = nullptr);
    ~AppSettings() override = default;

    static AppSettings *create(QQmlEngine *, QJSEngine *) {
        auto *s = new AppSettings();
        QQmlEngine::setObjectOwnership(s, QQmlEngine::CppOwnership);
        return s;
    }

    qreal volume() const;
    void setVolume(qreal v);
    bool isMuted() const;
    void setIsMuted(bool v);
    bool isLooping() const;
    void setIsLooping(bool v);
    QString currentTheme() const;
    void setCurrentTheme(const QString &v);
    QStringList lastPlaylist() const;
    void setLastPlaylist(const QStringList &v);
    int lastPlaylistIndex() const;
    void setLastPlaylistIndex(int v);
    qint64 lastPosition() const;
    void setLastPosition(qint64 v);
    bool showPlaylist() const;
    void setShowPlaylist(bool v);
    bool showSleepTimer() const;
    void setShowSleepTimer(bool v);
    int windowWidth() const;
    void setWindowWidth(int v);
    int windowHeight() const;
    void setWindowHeight(int v);

    Q_INVOKABLE void saveAll();

signals:
    void volumeChanged();
    void mutedChanged();
    void loopingChanged();
    void currentThemeChanged();
    void lastPlaylistChanged();
    void lastPlaylistIndexChanged();
    void lastPositionChanged();
    void showPlaylistChanged();
    void showSleepTimerChanged();
    void windowSizeChanged();

private:
    QSettings m_settings;
};

#endif
