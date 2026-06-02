import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import RainSounds

Item {
    id: root

    implicitHeight: layout.implicitHeight
    implicitWidth: layout.implicitWidth

    property bool isPlaying: AudioManager ? AudioManager.isPlaying : false
    property bool isLoaded: AudioManager ? AudioManager.isLoaded : false
    property bool isLooping: AudioManager ? AudioManager.isLooping : false

    RowLayout {
        id: layout
        anchors.fill: parent
        spacing: Theme.spaceLg

        // Loop button
        Rectangle {
            id: loopBtn
            Layout.preferredWidth: 44
            Layout.preferredHeight: 44
            radius: Theme.radiusMd
            color: loopMouseArea.containsMouse ? Theme.panelStep3 : "transparent"

            Image {
                anchors.centerIn: parent
                width: 24
                height: 24
                source: root.isLooping
                        ? "qrc:/qt/qml/RainSounds/assets/icons/loop_active.svg"
                        : "qrc:/qt/qml/RainSounds/assets/icons/loop.svg"

                Behavior on source {
                    NumberAnimation { duration: Theme.animHover }
                }
            }

            MouseArea {
                id: loopMouseArea
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: {
                    if (AudioManager) {
                        AudioManager.isLooping = !AudioManager.isLooping
                    }
                }
            }

            Behavior on color {
                ColorAnimation { duration: Theme.animHover }
            }
        }

        // Stop button
        Rectangle {
            id: stopBtn
            Layout.preferredWidth: 44
            Layout.preferredHeight: 44
            radius: Theme.radiusFull
            color: stopMouseArea.containsMouse ? Theme.panelStep3 : Theme.panelStep2
            opacity: root.isLoaded ? 1.0 : 0.3
            border.color: Theme.borderDefault
            border.width: 1

            Image {
                anchors.centerIn: parent
                width: 18
                height: 18
                source: "qrc:/qt/qml/RainSounds/assets/icons/stop.svg"
            }

            MouseArea {
                id: stopMouseArea
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: root.isLoaded ? Qt.PointingHandCursor : Qt.ForbiddenCursor
                onClicked: {
                    if (AudioManager && root.isLoaded) {
                        AudioManager.stop()
                    }
                }
            }

            scale: stopMouseArea.pressed ? 0.92 : 1.0
            Behavior on scale {
                NumberAnimation { duration: Theme.animHover; easing.type: Easing.OutBack }
            }
            Behavior on color {
                ColorAnimation { duration: Theme.animHover }
            }
        }

        // Play/Pause main button (hero element)
        Rectangle {
            id: playBtn
            Layout.preferredWidth: 64
            Layout.preferredHeight: 64
            radius: Theme.radiusFull

            gradient: Gradient {
                GradientStop {
                    position: 0.0
                    color: playMouseArea.containsMouse ? "#8cc8b0" : Theme.accentPrimary
                }
                GradientStop {
                    position: 1.0
                    color: playMouseArea.containsMouse ? "#5ca890" : "#4a8e72"
                }
            }

            opacity: root.isLoaded ? 1.0 : 0.3
            enabled: root.isLoaded

            // Soft glow shadow (Claymorphism-inspired)
            layer.enabled: root.isLoaded
            layer.effect: Item {
                Rectangle {
                    anchors.fill: parent
                    anchors.margins: -4
                    radius: width / 2
                    color: Qt.rgba(0.49, 0.72, 0.63, 0.15)
                }
            }

            Image {
                anchors.centerIn: parent
                width: 28
                height: 28
                source: root.isPlaying
                        ? "qrc:/qt/qml/RainSounds/assets/icons/pause.svg"
                        : "qrc:/qt/qml/RainSounds/assets/icons/play.svg"
            }

            MouseArea {
                id: playMouseArea
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: root.isLoaded ? Qt.PointingHandCursor : Qt.ForbiddenCursor
                onClicked: {
                    if (AudioManager && root.isLoaded) {
                        AudioManager.togglePlayPause()
                    }
                }
            }

            scale: playMouseArea.pressed ? 0.9 : (playMouseArea.containsMouse ? 1.05 : 1.0)
            Behavior on scale {
                NumberAnimation { duration: Theme.animHover; easing.type: Easing.OutBack }
            }
        }

        // Spacer for symmetry
        Item {
            Layout.preferredWidth: 44
            Layout.preferredHeight: 44
        }
    }
}
