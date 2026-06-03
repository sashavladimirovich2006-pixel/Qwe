#include "AudioVisualizer.h"
#include <QtMath>

static double seededRandom(int seed)
{
    // Simple pseudo-random based on seed for deterministic but varied bars
    unsigned int s = static_cast<unsigned int>(seed);
    s = s * 1103515245 + 12345;
    return static_cast<double>((s / 65536) % 32768) / 32768.0;
}

AudioVisualizer::AudioVisualizer(QObject *parent)
    : QObject(parent)
    , m_timer(new QTimer(this))
{
    m_timer->setInterval(60); // ~16fps

    for (int i = 0; i < barCount(); i++) {
        m_bars.append(0.0);
        m_smoothed.append(0.0);
    }

    connect(m_timer, &QTimer::timeout, this, &AudioVisualizer::onTick);
}

bool AudioVisualizer::isActive() const { return m_isActive; }
QVariantList AudioVisualizer::bars() const { return m_bars; }

void AudioVisualizer::setActive(bool active)
{
    if (m_isActive == active) return;
    m_isActive = active;
    if (active) {
        m_timer->start();
    } else {
        m_timer->stop();
        for (int i = 0; i < barCount(); i++)
            m_smoothed[i] = 0.0;
        m_bars.clear();
        for (int i = 0; i < barCount(); i++)
            m_bars.append(0.0);
        emit barsChanged();
    }
    emit activeChanged();
}

void AudioVisualizer::onTick()
{
    static int tick = 0;
    tick++;

    for (int i = 0; i < barCount(); i++) {
        // Generate pseudo-random target based on frequency band and time
        double freq = static_cast<double>(i) / barCount();
        double target = seededRandom(tick * 100 + i * 7) * (1.0 - freq * 0.5);

        // Bass-heavy distribution: lower frequencies get higher values
        double bassBoost = qMax(0.0, 1.0 - freq * 1.5);
        target = target * 0.4 + bassBoost * seededRandom(tick * 50 + i) * 0.6;

        // Smooth animation: fast attack, slow release
        double smoothing = target > m_smoothed[i] ? 0.4 : 0.12;
        m_smoothed[i] = m_smoothed[i] + (target - m_smoothed[i]) * smoothing;

        m_bars[i] = qBound(0.0, m_smoothed[i], 1.0);
    }

    emit barsChanged();
}
