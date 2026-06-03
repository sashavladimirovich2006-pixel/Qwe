#include <QApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QQuickStyle>

#include "AudioManager.h"
#include "Logger.h"
#include "Theme.h"

int main(int argc, char *argv[])
{
    QApplication app(argc, argv);
    app.setApplicationName("RainSounds");
    app.setOrganizationName("Qwe");
    app.setApplicationVersion("1.0.0");
    app.setQuitOnLastWindowClosed(false);

    LOG_INFO("=== RainSounds v1.0.0 starting ===");

    QQuickStyle::setStyle("Material");

    QQmlApplicationEngine engine;

    const QUrl url(QStringLiteral("qrc:/qt/qml/RainSounds/qml/Main.qml"));

    QObject::connect(
        &engine, &QQmlApplicationEngine::objectCreationFailed,
        &app, [](const QUrl &url) {
            qCritical() << "QML creation failed for:" << url;
        }, Qt::QueuedConnection);

    QObject::connect(
        &engine, &QQmlApplicationEngine::warnings,
        &app, [](const QList<QQmlError> &warnings) {
            for (const auto &w : warnings) {
                qCritical() << "QML Warning:" << w.toString();
            }
        }, Qt::DirectConnection);

    engine.load(url);

    if (engine.rootObjects().isEmpty()) {
        LOG_ERROR("No root QML objects loaded, exiting");
        return -1;
    }

    LOG_INFO("Application started successfully");
    return app.exec();
}
