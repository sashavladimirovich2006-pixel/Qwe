#include "TrayManager.h"
#include <QPainter>
#include <QPainterPath>

TrayManager::TrayManager(QObject *parent)
    : QObject(parent)
    , m_tray(new QSystemTrayIcon(this))
    , m_menu(new QMenu())
{
    m_playAction = m_menu->addAction("\u25B6 Play");
    m_pauseAction = m_menu->addAction("\u23F8 Pause");
    m_stopAction = m_menu->addAction("\u23F9 Stop");
    m_menu->addSeparator();
    auto *showAction = m_menu->addAction("Show Window");
    m_menu->addSeparator();
    auto *quitAction = m_menu->addAction("Quit");

    m_pauseAction->setVisible(false);

    connect(m_playAction, &QAction::triggered, this, &TrayManager::playClicked);
    connect(m_pauseAction, &QAction::triggered, this, &TrayManager::pauseClicked);
    connect(m_stopAction, &QAction::triggered, this, &TrayManager::stopClicked);
    connect(showAction, &QAction::triggered, this, &TrayManager::showWindowClicked);
    connect(quitAction, &QAction::triggered, this, &TrayManager::quitClicked);

    m_tray->setContextMenu(m_menu);
    m_tray->setToolTip("Rain Sounds");

    connect(m_tray, &QSystemTrayIcon::activated, this, [this](QSystemTrayIcon::ActivationReason reason) {
        if (reason == QSystemTrayIcon::Trigger || reason == QSystemTrayIcon::DoubleClick) {
            emit showWindowClicked();
        }
    });

    updateIcon();
}

TrayManager::~TrayManager()
{
    delete m_menu;
}

bool TrayManager::isPlaying() const { return m_isPlaying; }

void TrayManager::setIsPlaying(bool playing)
{
    if (m_isPlaying == playing) return;
    m_isPlaying = playing;
    m_playAction->setVisible(!playing);
    m_pauseAction->setVisible(playing);
    updateIcon();
    updateTooltip();
    emit isPlayingChanged();
}

QString TrayManager::trackName() const { return m_trackName; }

void TrayManager::setTrackName(const QString &name)
{
    if (m_trackName == name) return;
    m_trackName = name;
    updateTooltip();
    emit trackNameChanged();
}

void TrayManager::show()
{
    m_tray->show();
}

void TrayManager::showMessage(const QString &title, const QString &message)
{
    m_tray->showMessage(title, message, QSystemTrayIcon::Information, 2000);
}

void TrayManager::updateIcon()
{
    QPixmap pixmap(32, 32);
    pixmap.fill(Qt::transparent);
    QPainter painter(&pixmap);
    painter.setRenderHint(QPainter::Antialiasing);

    QColor dropColor = m_isPlaying ? QColor("#7cb8a0") : QColor("#6a667a");
    painter.setPen(Qt::NoPen);
    painter.setBrush(dropColor);

    QPainterPath path;
    path.moveTo(16, 2);
    path.cubicTo(16, 2, 4, 16, 4, 22);
    path.cubicTo(4, 28, 9, 30, 16, 30);
    path.cubicTo(23, 30, 28, 28, 28, 22);
    path.cubicTo(28, 16, 16, 2, 16, 2);
    painter.drawPath(path);

    m_tray->setIcon(QIcon(pixmap));
}

void TrayManager::updateTooltip()
{
    QString tip = "Rain Sounds";
    if (!m_trackName.isEmpty()) {
        tip += " - " + m_trackName;
    }
    if (m_isPlaying) {
        tip += " [Playing]";
    }
    m_tray->setToolTip(tip);
}
