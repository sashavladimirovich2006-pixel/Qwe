import QtQuick
import QtQuick.Layouts
import RainSounds

Item {
    id: root

    implicitHeight: layout.implicitHeight
    implicitWidth: layout.implicitWidth

    ColumnLayout {
        id: layout
        anchors.fill: parent
        spacing: Theme.spaceSm

        // Raindrop icon
        Image {
            source: "qrc:/qt/qml/RainSounds/assets/icons/raindrop.svg"
            Layout.preferredWidth: 48
            Layout.preferredHeight: 48
            Layout.alignment: Qt.AlignHCenter

            NumberAnimation on rotation {
                from: -5
                to: 5
                duration: 3000
                loops: Animation.Infinite
                easing.type: Easing.InOutSine
                running: AudioManager ? AudioManager.isPlaying : false
            }
        }

        // Track name
        Text {
            text: AudioManager && AudioManager.isLoaded
                  ? AudioManager.trackName
                  : "No track loaded"
            font.family: Theme.fontFamily
            font.pixelSize: Theme.fontSizeXxl
            font.weight: Font.DemiBold
            color: AudioManager && AudioManager.isLoaded
                   ? Theme.textPrimary
                   : Theme.textTertiary
            Layout.alignment: Qt.AlignHCenter
            elide: Text.ElideMiddle
            Layout.maximumWidth: root.width - Theme.spaceXl

            Behavior on color {
                ColorAnimation { duration: Theme.animToggle }
            }
        }

        // Time display
        Text {
            text: AudioManager && AudioManager.isLoaded
                  ? AudioManager.formatTime(AudioManager.position) + " / " + AudioManager.formatTime(AudioManager.duration)
                  : "0:00 / 0:00"
            font.family: Theme.fontFamily
            font.pixelSize: Theme.fontSizeMd
            font.letterSpacing: 0.5
            color: Theme.textSecondary
            Layout.alignment: Qt.AlignHCenter
        }
    }
}
