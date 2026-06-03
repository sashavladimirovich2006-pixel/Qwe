#ifndef AUDIO_MANAGER_H
#define AUDIO_MANAGER_H

#include <QObject>
#include <QMediaPlayer>
#include <QAudioOutput>
#include <QUrl>
#include <QFileInfo>
#include <QQmlEngine>

class AudioManager : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

    Q_PROPERTY(bool isPlaying READ isPlaying NOTIFY playingChanged)
    Q_PROPERTY(bool isLoaded READ isLoaded NOTIFY loadedChanged)
    Q_PROPERTY(bool isLooping READ isLooping WRITE setIsLooping NOTIFY loopingChanged)
    Q_PROPERTY(qreal volume READ volume WRITE setVolume NOTIFY volumeChanged)
    Q_PROPERTY(bool isMuted READ isMuted WRITE setIsMuted NOTIFY mutedChanged)
    Q_PROPERTY(qint64 position READ position WRITE setPosition NOTIFY positionChanged)
    Q_PROPERTY(qint64 duration READ duration NOTIFY durationChanged)
    Q_PROPERTY(QString trackName READ trackName NOTIFY trackNameChanged)
    Q_PROPERTY(qreal playbackRate READ playbackRate WRITE setPlaybackRate NOTIFY playbackRateChanged)

public:
    explicit AudioManager(QObject *parent = nullptr);
    ~AudioManager() override;

    static AudioManager *create(QQmlEngine *, QJSEngine *) {
        auto *a = new AudioManager();
        QQmlEngine::setObjectOwnership(a, QQmlEngine::CppOwnership);
        return a;
    }

    bool isPlaying() const;
    bool isLoaded() const;
    bool isLooping() const;
    void setIsLooping(bool looping);
    qreal volume() const;
    void setVolume(qreal volume);
    bool isMuted() const;
    void setIsMuted(bool muted);
    qint64 position() const;
    void setPosition(qint64 position);
    qint64 duration() const;
    QString trackName() const;
    qreal playbackRate() const;
    void setPlaybackRate(qreal rate);

    Q_INVOKABLE void loadFile(const QString &filePath);
    Q_INVOKABLE void play();
    Q_INVOKABLE void pause();
    Q_INVOKABLE void stop();
    Q_INVOKABLE void togglePlayPause();
    Q_INVOKABLE QString formatTime(qint64 ms) const;

signals:
    void playingChanged();
    void loadedChanged();
    void loopingChanged();
    void volumeChanged();
    void mutedChanged();
    void positionChanged();
    void durationChanged();
    void trackNameChanged();
    void playbackRateChanged();
    void loadError(const QString &error);
    void trackEnded();

private slots:
    void onPlaybackStateChanged(QMediaPlayer::PlaybackState state);
    void onMediaStatusChanged(QMediaPlayer::MediaStatus status);
    void onPositionChanged(qint64 position);
    void onDurationChanged(qint64 duration);
    void onErrorOccurred(QMediaPlayer::Error error, const QString &errorString);

private:
    QMediaPlayer *m_player;
    QAudioOutput *m_audioOutput;
    bool m_isLoaded = false;
    bool m_isLooping = false;
    QString m_trackName;
};

#endif
