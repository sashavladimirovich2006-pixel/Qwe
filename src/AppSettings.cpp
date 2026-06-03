#include "AppSettings.h"

AppSettings::AppSettings(QObject *parent)
    : QObject(parent)
    , m_settings("Qwe", "RainSounds")
{
}

qreal AppSettings::volume() const { return m_settings.value("audio/volume", 0.7).toReal(); }
void AppSettings::setVolume(qreal v) { m_settings.setValue("audio/volume", v); emit volumeChanged(); }

bool AppSettings::isMuted() const { return m_settings.value("audio/muted", false).toBool(); }
void AppSettings::setIsMuted(bool v) { m_settings.setValue("audio/muted", v); emit mutedChanged(); }

bool AppSettings::isLooping() const { return m_settings.value("audio/looping", false).toBool(); }
void AppSettings::setIsLooping(bool v) { m_settings.setValue("audio/looping", v); emit loopingChanged(); }

QString AppSettings::currentTheme() const { return m_settings.value("ui/theme", "Cozy").toString(); }
void AppSettings::setCurrentTheme(const QString &v) { m_settings.setValue("ui/theme", v); emit currentThemeChanged(); }

QStringList AppSettings::lastPlaylist() const { return m_settings.value("playlist/tracks").toStringList(); }
void AppSettings::setLastPlaylist(const QStringList &v) { m_settings.setValue("playlist/tracks", v); emit lastPlaylistChanged(); }

int AppSettings::lastPlaylistIndex() const { return m_settings.value("playlist/index", -1).toInt(); }
void AppSettings::setLastPlaylistIndex(int v) { m_settings.setValue("playlist/index", v); emit lastPlaylistIndexChanged(); }

qint64 AppSettings::lastPosition() const { return m_settings.value("audio/position", 0).toLongLong(); }
void AppSettings::setLastPosition(qint64 v) { m_settings.setValue("audio/position", v); emit lastPositionChanged(); }

bool AppSettings::showPlaylist() const { return m_settings.value("ui/showPlaylist", false).toBool(); }
void AppSettings::setShowPlaylist(bool v) { m_settings.setValue("ui/showPlaylist", v); emit showPlaylistChanged(); }

bool AppSettings::showSleepTimer() const { return m_settings.value("ui/showSleepTimer", false).toBool(); }
void AppSettings::setShowSleepTimer(bool v) { m_settings.setValue("ui/showSleepTimer", v); emit showSleepTimerChanged(); }

int AppSettings::windowWidth() const { return m_settings.value("window/width", 800).toInt(); }
void AppSettings::setWindowWidth(int v) { m_settings.setValue("window/width", v); emit windowSizeChanged(); }

int AppSettings::windowHeight() const { return m_settings.value("window/height", 620).toInt(); }
void AppSettings::setWindowHeight(int v) { m_settings.setValue("window/height", v); emit windowSizeChanged(); }

void AppSettings::saveAll() { m_settings.sync(); }
