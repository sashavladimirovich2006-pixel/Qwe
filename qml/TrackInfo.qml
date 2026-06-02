import QtQuick
import QtQuick.Layouts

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
            source: "qrc:/RainSounds/assets/icons/raindrop.svg"
            Layout.preferredWidth: 48
            Layout.preferredHeight: 48
            Layout.alignment: Qt.AlignHCenter

            NumberAnimation on rotation {
                from: -5
                to: 5
                duration: 3000
                loops: Animation.Infinite
                easing.type: Easing.InOutSine
                running: audioManager ? audioManager.isPlaying : false
            }
        }

        // Track name
        Text {
            text: audioManager && audioManager.isLoaded
                  ? audioManager.trackName
                  : "No track loaded"
            font.family: Theme.fontFamily
            font.pixelSize: Theme.fontSizeXxl
            font.weight: Font.DemiBold
            color: audioManager && audioManager.isLoaded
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
            text: audioManager && audioManager.isLoaded
                  ? audioManager.formatTime(audioManager.position) + " / " + audioManager.formatTime(audioManager.duration)
                  : "0:00 / 0:00"
            font.family: Theme.fontFamily
            font.pixelSize: Theme.fontSizeMd
            font.letterSpacing: 0.5
            color: Theme.textSecondary
            Layout.alignment: Qt.AlignHCenter
        }
    }
}
