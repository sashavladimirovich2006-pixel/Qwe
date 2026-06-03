#pragma once

#include <QObject>
#include <QTimer>
#include <QQmlEngine>

class SleepTimer : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

    Q_PROPERTY(bool isActive READ isActive NOTIFY activeChanged)
    Q_PROPERTY(int remainingSeconds READ remainingSeconds NOTIFY remainingSecondsChanged)
    Q_PROPERTY(int totalSeconds READ totalSeconds NOTIFY totalSecondsChanged)

public:
    explicit SleepTimer(QObject *parent = nullptr);

    bool isActive() const;
    int remainingSeconds() const;
    int totalSeconds() const;

    Q_INVOKABLE void start(int minutes);
    Q_INVOKABLE void cancel();

signals:
    void activeChanged();
    void remainingSecondsChanged();
    void totalSecondsChanged();
    void timerFinished();
    void fadeStarted();
    void volumeAdjustNeeded(qreal fadeProgress);
    void cancelled();

private slots:
    void onTick();

private:
    QTimer *m_timer;
    int m_remainingSeconds;
    int m_totalSeconds;
    bool m_isActive;
    qreal m_initialVolume;
    static constexpr int FADE_DURATION_SECONDS = 30;
};
