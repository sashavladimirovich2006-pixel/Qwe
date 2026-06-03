#include "AudioManager.h"
#include "Logger.h"

AudioManager::AudioManager(QObject *parent)
    : QObject(parent)
    , m_player(new QMediaPlayer(this))
    , m_audioOutput(new QAudioOutput(this))
{
    m_player->setAudioOutput(m_audioOutput);
    m_audioOutput->setVolume(0.7);

    connect(m_player, &QMediaPlayer::playbackStateChanged,
            this, &AudioManager::onPlaybackStateChanged);
    connect(m_player, &QMediaPlayer::mediaStatusChanged,
            this, &AudioManager::onMediaStatusChanged);
    connect(m_player, &QMediaPlayer::positionChanged,
            this, &AudioManager::onPositionChanged);
    connect(m_player, &QMediaPlayer::durationChanged,
            this, &AudioManager::onDurationChanged);
    connect(m_player, &QMediaPlayer::errorOccurred,
            this, &AudioManager::onErrorOccurred);

    LOG_INFO("AudioManager initialized");
}

AudioManager::~AudioManager()
{
    LOG_INFO("AudioManager destroyed");
}

bool AudioManager::isPlaying() const
{
    return m_player->playbackState() == QMediaPlayer::PlayingState;
}

bool AudioManager::isLoaded() const
{
    return m_isLoaded;
}

bool AudioManager::isLooping() const
{
    return m_isLooping;
}

void AudioManager::setIsLooping(bool looping)
{
    if (m_isLooping != looping) {
        m_isLooping = looping;
        LOG_DEBUG(QString("Loop mode: %1").arg(looping ? "ON" : "OFF"));
        emit loopingChanged();
    }
}

qreal AudioManager::volume() const
{
    return m_audioOutput->volume();
}

void AudioManager::setVolume(qreal volume)
{
    if (qFuzzyCompare(double(m_audioOutput->volume()), double(volume)))
        return;
    m_audioOutput->setVolume(qBound(0.0, volume, 1.0));
    emit volumeChanged();
}

bool AudioManager::isMuted() const
{
    return m_audioOutput->isMuted();
}

void AudioManager::setIsMuted(bool muted)
{
    if (m_audioOutput->isMuted() == muted)
        return;
    m_audioOutput->setMuted(muted);
    emit mutedChanged();
}

qint64 AudioManager::position() const
{
    return m_player->position();
}

void AudioManager::setPosition(qint64 position)
{
    m_player->setPosition(position);
}

qint64 AudioManager::duration() const
{
    return m_player->duration();
}

QString AudioManager::trackName() const
{
    return m_trackName;
}

qreal AudioManager::playbackRate() const
{
    return m_player->playbackRate();
}

void AudioManager::setPlaybackRate(qreal rate)
{
    if (qFuzzyCompare(double(m_player->playbackRate()), double(rate)))
        return;
    m_player->setPlaybackRate(rate);
    LOG_DEBUG(QString("Playback rate changed to %1").arg(rate));
    emit playbackRateChanged();
}

void AudioManager::loadFile(const QString &filePath)
{
    LOG_INFO("Loading file: " + filePath);

    QFileInfo fileInfo(filePath);
    if (!fileInfo.exists()) {
        QString error = "File does not exist: " + filePath;
        LOG_ERROR(error);
        emit loadError(error);
        return;
    }

    QString suffix = fileInfo.suffix().toLower();
    QStringList supported = {"mp3", "wav", "ogg", "flac", "aac", "m4a", "wma"};
    if (!supported.contains(suffix)) {
        QString error = "Unsupported audio format: ." + suffix;
        LOG_WARNING(error);
        emit loadError(error);
        return;
    }

    m_trackName = fileInfo.completeBaseName();
    m_isLoaded = true;

    m_player->setSource(QUrl::fromLocalFile(filePath));

    LOG_INFO(QString("Track loaded: %1 (format: .%2)").arg(m_trackName, suffix));

    emit trackNameChanged();
    emit loadedChanged();
}

void AudioManager::play()
{
    if (!m_isLoaded) {
        LOG_WARNING("Cannot play: no track loaded");
        return;
    }
    m_player->play();
    LOG_INFO("Playback started");
}

void AudioManager::pause()
{
    m_player->pause();
    LOG_INFO("Playback paused");
}

void AudioManager::stop()
{
    m_player->stop();
    m_player->setPosition(0);
    LOG_INFO("Playback stopped");
}

void AudioManager::togglePlayPause()
{
    if (isPlaying()) {
        pause();
    } else {
        play();
    }
}

QString AudioManager::formatTime(qint64 ms) const
{
    int totalSeconds = static_cast<int>(ms / 1000);
    int minutes = totalSeconds / 60;
    int seconds = totalSeconds % 60;
    return QString("%1:%2").arg(minutes).arg(seconds, 2, 10, QChar('0'));
}

void AudioManager::onPlaybackStateChanged(QMediaPlayer::PlaybackState state)
{
    LOG_DEBUG(QString("Playback state: %1").arg(
        state == QMediaPlayer::PlayingState ? "Playing" :
        state == QMediaPlayer::PausedState ? "Paused" : "Stopped"));
    emit playingChanged();
}

void AudioManager::onMediaStatusChanged(QMediaPlayer::MediaStatus status)
{
    if (status == QMediaPlayer::EndOfMedia) {
        if (m_isLooping) {
            m_player->setPosition(0);
            m_player->play();
            LOG_DEBUG("Looping: restarting playback");
        } else {
            LOG_DEBUG("End of media reached");
            emit trackEnded();
        }
    }
}

void AudioManager::onPositionChanged(qint64 position)
{
    emit positionChanged();
}

void AudioManager::onDurationChanged(qint64 duration)
{
    LOG_DEBUG(QString("Duration: %1 ms").arg(duration));
    emit durationChanged();
}

void AudioManager::onErrorOccurred(QMediaPlayer::Error error, const QString &errorString)
{
    QString errorMsg = QString("MediaPlayer error %1: %2").arg(static_cast<int>(error)).arg(errorString);
    LOG_ERROR(errorMsg);
    emit loadError(errorMsg);
}
