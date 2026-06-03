#include "SleepTimer.h"

SleepTimer::SleepTimer(QObject *parent)
    : QObject(parent)
    , m_timer(new QTimer(this))
    , m_remainingSeconds(0)
    , m_totalSeconds(0)
    , m_isActive(false)
    , m_initialVolume(0.0)
{
    m_timer->setInterval(1000);
    connect(m_timer, &QTimer::timeout, this, &SleepTimer::onTick);
}

bool SleepTimer::isActive() const
{
    return m_isActive;
}

int SleepTimer::remainingSeconds() const
{
    return m_remainingSeconds;
}

int SleepTimer::totalSeconds() const
{
    return m_totalSeconds;
}

void SleepTimer::start(int minutes)
{
    m_totalSeconds = minutes * 60;
    m_remainingSeconds = m_totalSeconds;
    m_isActive = true;
    m_initialVolume = 0.0; // Will be set when fade starts

    m_timer->start();

    emit activeChanged();
    emit totalSecondsChanged();
    emit remainingSecondsChanged();
}

void SleepTimer::cancel()
{
    m_timer->stop();
    m_isActive = false;
    m_remainingSeconds = 0;
    m_totalSeconds = 0;
    m_initialVolume = 0.0;

    emit activeChanged();
    emit totalSecondsChanged();
    emit remainingSecondsChanged();
    emit cancelled();
}

void SleepTimer::onTick()
{
    if (m_remainingSeconds > 0) {
        m_remainingSeconds--;
        emit remainingSecondsChanged();

        // Start fade-out when 30 seconds remaining
        if (m_remainingSeconds == FADE_DURATION_SECONDS) {
            emit fadeStarted();
        }

        // Emit volume adjustment during fade
        if (m_remainingSeconds <= FADE_DURATION_SECONDS && m_remainingSeconds > 0) {
            qreal fadeProgress = static_cast<qreal>(FADE_DURATION_SECONDS - m_remainingSeconds) / FADE_DURATION_SECONDS;
            emit volumeAdjustNeeded(fadeProgress);
        }

        if (m_remainingSeconds == 0) {
            m_timer->stop();
            m_isActive = false;
            emit activeChanged();
            emit timerFinished();
        }
    }
}
