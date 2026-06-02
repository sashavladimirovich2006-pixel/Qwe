#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QQuickStyle>
#include <QIcon>
#include <QDir>

#include "AudioManager.h"
#include "Logger.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    app.setApplicationName("RainSounds");
    app.setOrganizationName("Qwe");
    app.setApplicationVersion("1.0.0");

    LOG_INFO("=== RainSounds v1.0.0 starting ===");

    QQuickStyle::setStyle("Material");

    QQmlApplicationEngine engine;

    AudioManager audioManager;
    engine.rootContext()->setContextProperty("audioManager", &audioManager);

    const QUrl url(QStringLiteral("qrc:/RainSounds/qml/Main.qml"));
    QObject::connect(
        &engine, &QQmlApplicationEngine::objectCreationFailed,
        &app, [](const QUrl &url) {
            LOG_ERROR("Failed to load QML: " + url.toString());
        }, Qt::QueuedConnection);

    engine.load(url);

    if (engine.rootObjects().isEmpty()) {
        LOG_ERROR("No root QML objects loaded, exiting");
        return -1;
    }

    LOG_INFO("Application started successfully");
    return app.exec();
}
