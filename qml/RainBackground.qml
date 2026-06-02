import QtQuick
import RainSounds

Item {
    id: root

    property bool isPlaying: AudioManager ? AudioManager.isPlaying : false
    property real glowOpacity: isPlaying ? 0.06 : 0.02

    // Animated rain drops
    Repeater {
        id: rainRepeater
        model: 25

        delegate: Rectangle {
            id: raindrop

            required property int index

            x: Math.random() * root.width
            y: -20
            width: 2
            height: 10 + Math.random() * 15
            radius: 1
            color: Qt.rgba(0.5, 0.8, 0.9, 0.08 + Math.random() * 0.12)
            opacity: root.isPlaying ? 0.8 : 0.2

            SequentialAnimation on y {
                loops: Animation.Infinite
                NumberAnimation {
                    from: -20
                    to: root.height + 20
                    duration: 2000 + Math.random() * 3000
                    easing.type: Easing.Linear
                }
            }

            Behavior on opacity {
                NumberAnimation { duration: Theme.animToggle; easing.type: Easing.InOutQuad }
            }
        }
    }

    // Subtle radial glow in the center
    Rectangle {
        anchors.centerIn: parent
        width: root.width * 0.6
        height: root.height * 0.6
        radius: width / 2
        color: Qt.rgba(0.3, 0.5, 0.45, root.glowOpacity)

        Behavior on color {
            ColorAnimation { duration: Theme.animToggle }
        }
    }
}
