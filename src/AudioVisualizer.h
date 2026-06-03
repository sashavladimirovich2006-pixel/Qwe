#ifndef AUDIO_VISUALIZER_H
#define AUDIO_VISUALIZER_H

#include <QObject>
#include <QTimer>
#include <QVariantList>
#include <QQmlEngine>

class AudioVisualizer : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

    Q_PROPERTY(bool isActive READ isActive NOTIFY activeChanged)
    Q_PROPERTY(QVariantList bars READ bars NOTIFY barsChanged)
    Q_PROPERTY(int barCount READ barCount CONSTANT)

public:
    explicit AudioVisualizer(QObject *parent = nullptr);
    ~AudioVisualizer() override = default;

    static AudioVisualizer *create(QQmlEngine *, QJSEngine *) {
        auto *v = new AudioVisualizer();
        QQmlEngine::setObjectOwnership(v, QQmlEngine::CppOwnership);
        return v;
    }

    bool isActive() const;
    QVariantList bars() const;
    int barCount() const { return 24; }

    Q_INVOKABLE void setActive(bool active);

signals:
    void activeChanged();
    void barsChanged();

private slots:
    void onTick();

private:
    QTimer *m_timer;
    bool m_isActive = false;
    QVariantList m_bars;
    QList<double> m_smoothed;
};

#endif
