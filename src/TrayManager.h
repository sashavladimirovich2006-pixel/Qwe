#ifndef TRAY_MANAGER_H
#define TRAY_MANAGER_H

#include <QObject>
#include <QSystemTrayIcon>
#include <QMenu>
#include <QAction>
#include <QQmlEngine>

class TrayManager : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

    Q_PROPERTY(bool isPlaying READ isPlaying WRITE setIsPlaying NOTIFY isPlayingChanged)
    Q_PROPERTY(QString trackName READ trackName WRITE setTrackName NOTIFY trackNameChanged)

public:
    explicit TrayManager(QObject *parent = nullptr);
    ~TrayManager() override;

    static TrayManager *create(QQmlEngine *, QJSEngine *) {
        auto *t = new TrayManager();
        QQmlEngine::setObjectOwnership(t, QQmlEngine::CppOwnership);
        return t;
    }

    bool isPlaying() const;
    void setIsPlaying(bool playing);
    QString trackName() const;
    void setTrackName(const QString &name);

    Q_INVOKABLE void show();
    Q_INVOKABLE void showMessage(const QString &title, const QString &message);

signals:
    void isPlayingChanged();
    void trackNameChanged();
    void playClicked();
    void pauseClicked();
    void stopClicked();
    void quitClicked();
    void showWindowClicked();

private:
    void updateIcon();
    void updateTooltip();

    QSystemTrayIcon *m_tray;
    QMenu *m_menu;
    QAction *m_playAction;
    QAction *m_pauseAction;
    QAction *m_stopAction;
    bool m_isPlaying = false;
    QString m_trackName;
};

#endif
