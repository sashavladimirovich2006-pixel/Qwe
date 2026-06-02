#include "Logger.h"

Logger &Logger::instance()
{
    static Logger logger;
    return logger;
}

Logger::Logger(QObject *parent)
    : QObject(parent)
{
    QDir logsDir(QStandardPaths::writableLocation(QStandardPaths::AppDataLocation));
    if (!logsDir.exists()) {
        logsDir.mkpath(".");
    }

    m_filePath = logsDir.filePath("rainsounds.log");
    m_logFile.setFileName(m_filePath);

    bool opened = m_logFile.open(QIODevice::WriteOnly | QIODevice::Append | QIODevice::Text);
    if (opened) {
        m_stream.setDevice(&m_logFile);
        info("Logger initialized. Log file: " + m_filePath);
    } else {
        qWarning() << "Failed to open log file:" << m_filePath;
    }
}

Logger::~Logger()
{
    QMutexLocker locker(&m_mutex);
    m_stream.flush();
    m_logFile.close();
}

void Logger::log(Level level, const QString &message)
{
    QMutexLocker locker(&m_mutex);

    QString timestamp = QDateTime::currentDateTime().toString("yyyy-MM-dd hh:mm:ss.zzz");
    QString entry = QString("[%1] [%2] %3")
                        .arg(timestamp, levelToString(level), message);

    if (m_stream.device() && m_stream.device()->isOpen()) {
        m_stream << entry << "\n";
        m_stream.flush();
    }

    switch (level) {
    case Level::Debug:
        qDebug().noquote() << entry;
        break;
    case Level::Info:
        qInfo().noquote() << entry;
        break;
    case Level::Warning:
        qWarning().noquote() << entry;
        break;
    case Level::Error:
        qCritical().noquote() << entry;
        break;
    }
}

void Logger::debug(const QString &message) { log(Level::Debug, message); }
void Logger::info(const QString &message) { log(Level::Info, message); }
void Logger::warning(const QString &message) { log(Level::Warning, message); }
void Logger::error(const QString &message) { log(Level::Error, message); }

QString Logger::logFilePath() const { return m_filePath; }

QString Logger::levelToString(Level level) const
{
    switch (level) {
    case Level::Debug: return "DEBUG";
    case Level::Info: return "INFO";
    case Level::Warning: return "WARN";
    case Level::Error: return "ERROR";
    }
    return "UNKNOWN";
}
