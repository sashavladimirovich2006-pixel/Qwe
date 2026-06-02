import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: root

    color: "transparent"

    property bool isPlaying: audioManager ? audioManager.isPlaying : false

    // Animated rain drops on the background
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

            SequentialAnimation on y {
                loops: Animation.Infinite
                NumberAnimation {
                    from: -20
                    to: root.height + 20
                    duration: 2000 + Math.random() * 3000
                    easing.type: Easing.Linear
                }
            }

            NumberAnimation on opacity {
                from: 0
                to: root.isPlaying ? 1.0 : 0.3
                duration: Theme.animToggle
                easing.type: Easing.InOutQuad
            }
        }
    }

    // Subtle radial glow in the center
    Rectangle {
        anchors.centerIn: parent
        width: root.width * 0.6
        height: root.height * 0.6
        radius: width / 2
        gradient: Gradient {
            GradientStop { position: 0.0; color: Qt.rgba(0.3, 0.5, 0.45, root.isPlaying ? 0.06 : 0.02) }
            GradientStop { position: 1.0; color: "transparent" }
        }

        Behavior on gradient.stops {
            NumberAnimation { duration: Theme.animToggle }
        }
    }
}
