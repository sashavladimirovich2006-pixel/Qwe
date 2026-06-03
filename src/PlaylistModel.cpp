#include "PlaylistModel.h"
#include <QFileInfo>

PlaylistModel::PlaylistModel(QObject *parent)
    : QAbstractListModel(parent)
{
}

int PlaylistModel::rowCount(const QModelIndex &parent) const
{
    Q_UNUSED(parent)
    return m_tracks.size();
}

QVariant PlaylistModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid() || index.row() >= m_tracks.size())
        return QVariant();

    const Track &track = m_tracks.at(index.row());

    switch (role) {
    case NameRole:
        return track.name;
    case FilePathRole:
        return track.filePath;
    case DurationRole:
        return track.duration;
    default:
        return QVariant();
    }
}

QHash<int, QByteArray> PlaylistModel::roleNames() const
{
    return {
        {NameRole, "name"},
        {FilePathRole, "filePath"},
        {DurationRole, "duration"}
    };
}

int PlaylistModel::count() const
{
    return m_tracks.size();
}

int PlaylistModel::currentIndex() const
{
    return m_currentIndex;
}

void PlaylistModel::setCurrentIndex(int index)
{
    if (m_currentIndex == index)
        return;

    m_currentIndex = index;
    emit currentIndexChanged();
    emit trackSelected(index);
}

void PlaylistModel::addTrack(const QString &filePath)
{
    QFileInfo fileInfo(filePath);
    if (!fileInfo.exists())
        return;

    Track track;
    track.name = fileInfo.completeBaseName();
    track.filePath = filePath;
    track.duration = 0;

    beginInsertRows(QModelIndex(), m_tracks.size(), m_tracks.size());
    m_tracks.append(track);
    endInsertRows();

    if (m_tracks.size() == 1) {
        setCurrentIndex(0);
    }

    emit countChanged();
}

void PlaylistModel::removeTrack(int index)
{
    if (index < 0 || index >= m_tracks.size())
        return;

    beginRemoveRows(QModelIndex(), index, index);
    m_tracks.removeAt(index);
    endRemoveRows();

    if (m_currentIndex >= m_tracks.size()) {
        setCurrentIndex(m_tracks.size() - 1);
    } else if (m_currentIndex > index) {
        setCurrentIndex(m_currentIndex - 1);
    }

    emit countChanged();
}

void PlaylistModel::clear()
{
    if (m_tracks.isEmpty())
        return;

    beginResetModel();
    m_tracks.clear();
    endResetModel();

    setCurrentIndex(-1);
    emit countChanged();
}

QString PlaylistModel::getFilePath(int index) const
{
    if (index < 0 || index >= m_tracks.size())
        return QString();

    return m_tracks.at(index).filePath;
}

void PlaylistModel::moveTrack(int from, int to)
{
    if (from < 0 || from >= m_tracks.size() || to < 0 || to >= m_tracks.size())
        return;

    if (from == to)
        return;

    beginMoveRows(QModelIndex(), from, from, QModelIndex(), to > from ? to + 1 : to);
    m_tracks.move(from, to);
    endMoveRows();

    // Update current index if needed
    if (m_currentIndex == from) {
        m_currentIndex = to;
        emit currentIndexChanged();
    } else if (from < m_currentIndex && to >= m_currentIndex) {
        m_currentIndex--;
        emit currentIndexChanged();
    } else if (from > m_currentIndex && to <= m_currentIndex) {
        m_currentIndex++;
        emit currentIndexChanged();
    }
}
