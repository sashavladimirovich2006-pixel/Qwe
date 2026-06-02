import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import RainSounds

Item {
    id: root

    implicitHeight: 40
    implicitWidth: 180

    property real volumeValue: AudioManager ? AudioManager.volume : 0.7
    property bool muted: AudioManager ? AudioManager.isMuted : false

    RowLayout {
        anchors.fill: parent
        spacing: Theme.spaceSm

        // Volume icon button
        Rectangle {
            id: muteButton
            Layout.preferredWidth: 32
            Layout.preferredHeight: 32
            radius: Theme.radiusSm
            color: mouseArea.containsMouse ? Theme.panelStep3 : "transparent"

            Image {
                anchors.centerIn: parent
                source: root.muted
                        ? "qrc:/qt/qml/RainSounds/assets/icons/volume_mute.svg"
                        : "qrc:/qt/qml/RainSounds/assets/icons/volume.svg"
                width: 22
                height: 22
            }

            MouseArea {
                id: mouseArea
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: {
                    if (AudioManager) {
                        AudioManager.isMuted = !AudioManager.isMuted
                    }
                }
            }

            Behavior on color {
                ColorAnimation { duration: Theme.animHover }
            }
        }

        // Volume slider
        Slider {
            id: volumeSlider
            Layout.fillWidth: true
            Layout.preferredHeight: 32

            from: 0.0
            to: 1.0
            value: root.volumeValue
            stepSize: 0.01

            onMoved: {
                if (AudioManager) {
                    AudioManager.volume = value
                }
            }

            background: Rectangle {
                x: volumeSlider.leftPadding
                y: volumeSlider.topPadding + volumeSlider.availableHeight / 2 - height / 2
                implicitWidth: 120
                implicitHeight: 4
                width: volumeSlider.availableWidth
                height: implicitHeight
                radius: 2
                color: Theme.panelStep3

                Rectangle {
                    width: volumeSlider.visualPosition * parent.width
                    height: parent.height
                    color: Theme.accentPrimary
                    radius: 2

                    Behavior on width {
                        NumberAnimation { duration: 50 }
                    }
                }
            }

            handle: Rectangle {
                x: volumeSlider.leftPadding + volumeSlider.visualPosition * (volumeSlider.availableWidth - width)
                y: volumeSlider.topPadding + volumeSlider.availableHeight / 2 - height / 2
                implicitWidth: 14
                implicitHeight: 14
                radius: 7
                color: volumeSlider.pressed ? Theme.accentSecondary : Theme.accentPrimary
                border.width: 0

                scale: volumeSlider.pressed ? 1.2 : (volumeSlider.hovered ? 1.1 : 1.0)

                Behavior on scale {
                    NumberAnimation { duration: Theme.animHover; easing.type: Easing.OutBack }
                }
                Behavior on color {
                    ColorAnimation { duration: Theme.animHover }
                }
            }
        }
    }
}
