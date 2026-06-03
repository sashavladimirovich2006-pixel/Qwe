#pragma once

#include <QAbstractListModel>
#include <QQmlEngine>
#include <QUrl>

class PlaylistModel : public QAbstractListModel
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

    Q_PROPERTY(int count READ count NOTIFY countChanged)
    Q_PROPERTY(int currentIndex READ currentIndex WRITE setCurrentIndex NOTIFY currentIndexChanged)

public:
    enum Roles {
        NameRole = Qt::UserRole + 1,
        FilePathRole,
        DurationRole
    };

    explicit PlaylistModel(QObject *parent = nullptr);

    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;
    QHash<int, QByteArray> roleNames() const override;

    int count() const;
    int currentIndex() const;
    void setCurrentIndex(int index);

    Q_INVOKABLE void addTrack(const QString &filePath);
    Q_INVOKABLE void removeTrack(int index);
    Q_INVOKABLE void clear();
    Q_INVOKABLE QString getFilePath(int index) const;
    Q_INVOKABLE void moveTrack(int from, int to);

signals:
    void countChanged();
    void currentIndexChanged();
    void trackSelected(int index);

private:
    struct Track {
        QString name;
        QString filePath;
        qint64 duration = 0;
    };

    QList<Track> m_tracks;
    int m_currentIndex = -1;
};
