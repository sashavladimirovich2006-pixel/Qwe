#ifndef LOGGER_H
#define LOGGER_H

#include <QObject>
#include <QFile>
#include <QTextStream>
#include <QDateTime>
#include <QMutex>
#include <QDir>
#include <QStandardPaths>

class Logger : public QObject
{
    Q_OBJECT

public:
    enum class Level { Debug, Info, Warning, Error };
    Q_ENUM(Level)

    static Logger &instance();

    void log(Level level, const QString &message);
    void debug(const QString &message);
    void info(const QString &message);
    void warning(const QString &message);
    void error(const QString &message);

    QString logFilePath() const;

private:
    explicit Logger(QObject *parent = nullptr);
    ~Logger() override;

    Logger(const Logger &) = delete;
    Logger &operator=(const Logger &) = delete;

    QString levelToString(Level level) const;

    QFile m_logFile;
    QTextStream m_stream;
    QMutex m_mutex;
    QString m_filePath;
};

#define LOG_DEBUG(msg) Logger::instance().debug(msg)
#define LOG_INFO(msg) Logger::instance().info(msg)
#define LOG_WARNING(msg) Logger::instance().warning(msg)
#define LOG_ERROR(msg) Logger::instance().error(msg)

#endif
