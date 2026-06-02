import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Dialogs
import RainSounds

ApplicationWindow {
    id: root

    width: 420
    height: 620
    minimumWidth: 360
    minimumHeight: 520
    visible: true
    title: "Rain Sounds"
    color: Theme.canvasBg

    // === File Dialog for loading audio ===
    FileDialog {
        id: fileDialog
        title: "Select an audio file"
        nameFilters: ["Audio files (*.mp3 *.wav *.ogg *.flac *.aac *.m4a *.wma)", "All files (*)"]
        onAccepted: {
            if (AudioManager) {
                var path = selectedFile.toString()
                if (path.startsWith("file:///")) {
                    path = path.substring(8)
                }
                AudioManager.loadFile(path)
            }
        }
    }

    // === Main Layout ===
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Theme.spaceLg
        spacing: Theme.spaceMd

        // === Header ===
        RowLayout {
            Layout.fillWidth: true
            Layout.topMargin: Theme.spaceMd

            // App title
            Text {
                text: "Rain Sounds"
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSizeLg
                font.weight: Font.DemiBold
                color: Theme.textPrimary
                Layout.fillWidth: true
            }

            // Open file button
            Rectangle {
                id: openBtn
                Layout.preferredWidth: 120
                Layout.preferredHeight: 40
                radius: Theme.radiusMd
                color: openMouseArea.containsMouse ? Theme.panelStep3 : Theme.panelStep2
                border.color: openMouseArea.containsMouse ? Theme.borderActive : Theme.borderDefault
                border.width: 1

                RowLayout {
                    anchors.centerIn: parent
                    spacing: Theme.spaceSm

                    Image {
                        source: "qrc:/qt/qml/RainSounds/assets/icons/folder.svg"
                        width: 18
                        height: 18
                    }
                    Text {
                        text: "Open"
                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.fontSizeSm
                        font.weight: Font.Medium
                        color: Theme.accentWarm
                    }
                }

                MouseArea {
                    id: openMouseArea
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: fileDialog.open()
                }

                scale: openMouseArea.pressed ? 0.95 : 1.0
                Behavior on scale {
                    NumberAnimation { duration: Theme.animHover; easing.type: Easing.OutBack }
                }
                Behavior on color {
                    ColorAnimation { duration: Theme.animHover }
                }
                Behavior on border.color {
                    ColorAnimation { duration: Theme.animHover }
                }
            }
        }

        // === Central Player Card ===
        Rectangle {
            id: playerCard
            Layout.fillWidth: true
            Layout.fillHeight: true
            radius: Theme.radiusXl
            color: Theme.panelStep1
            border.color: Theme.borderSubtle
            border.width: 1
            clip: true

            // Animated rain background inside the card
            RainBackground {
                anchors.fill: parent
            }

            // Card content
            ColumnLayout {
                anchors.fill: parent
                anchors.margins: Theme.spaceLg
                spacing: Theme.spaceMd

                Item { Layout.fillHeight: true; Layout.preferredHeight: 20 }

                // Track info (name + time)
                TrackInfo {
                    Layout.fillWidth: true
                    Layout.alignment: Qt.AlignHCenter
                }

                // === Progress Bar ===
                Rectangle {
                    id: progressBar
                    Layout.fillWidth: true
                    Layout.preferredHeight: 6
                    Layout.leftMargin: Theme.spaceSm
                    Layout.rightMargin: Theme.spaceSm
                    radius: 3
                    color: Theme.panelStep3

                    Rectangle {
                        id: progressFill
                        width: (AudioManager && AudioManager.isLoaded && AudioManager.duration > 0)
                               ? (AudioManager.position / AudioManager.duration) * parent.width
                               : 0
                        height: parent.height
                        radius: 3
                        color: Theme.accentPrimary

                        Behavior on width {
                            NumberAnimation { duration: 100 }
                        }
                    }

                    // Clickable progress bar
                    MouseArea {
                        anchors.fill: parent
                        anchors.margins: -8
                        cursorShape: Qt.PointingHandCursor
                        onClicked: (mouse) => {
                            if (AudioManager && AudioManager.isLoaded && AudioManager.duration > 0) {
                                var ratio = mouse.x / parent.width
                                AudioManager.position = ratio * AudioManager.duration
                            }
                        }
                    }
                }

                // === Player Controls ===
                PlayerControls {
                    Layout.fillWidth: true
                    Layout.alignment: Qt.AlignHCenter
                    implicitWidth: 300
                    implicitHeight: 64
                }

                // === Volume Control ===
                VolumeSlider {
                    Layout.fillWidth: true
                    Layout.leftMargin: Theme.spaceXl
                    Layout.rightMargin: Theme.spaceXl
                    Layout.bottomMargin: Theme.spaceSm
                }

                Item { Layout.fillHeight: true; Layout.preferredHeight: 10 }
            }
        }

        // === Footer hint ===
        Text {
            text: "Load an audio file to start listening"
            font.family: Theme.fontFamily
            font.pixelSize: Theme.fontSizeXs
            color: Theme.textTertiary
            Layout.alignment: Qt.AlignHCenter
            Layout.bottomMargin: Theme.spaceSm

            opacity: (AudioManager && AudioManager.isLoaded) ? 0.0 : 1.0
            Behavior on opacity {
                NumberAnimation { duration: Theme.animToggle }
            }
        }
    }

    // === Error Toast ===
    Rectangle {
        id: errorToast
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: Theme.spaceXl
        width: errorText.implicitWidth + Theme.spaceXl
        height: errorText.implicitHeight + Theme.spaceMd
        radius: Theme.radiusMd
        color: Theme.panelStep3
        border.color: Qt.rgba(0.75, 0.44, 0.44, 0.3)
        border.width: 1
        visible: false
        opacity: 0

        Text {
            id: errorText
            anchors.centerIn: parent
            font.family: Theme.fontFamily
            font.pixelSize: Theme.fontSizeSm
            color: Theme.accentDanger
        }

        SequentialAnimation {
            id: toastAnimation
            PropertyAction { target: errorToast; property: "visible"; value: true }
            NumberAnimation { target: errorToast; property: "opacity"; from: 0; to: 1; duration: 200 }
            PauseAnimation { duration: 3000 }
            NumberAnimation { target: errorToast; property: "opacity"; from: 1; to: 0; duration: 400 }
            PropertyAction { target: errorToast; property: "visible"; value: false }
        }
    }

    Connections {
        target: AudioManager
        function onLoadError(error) {
            errorText.text = error
            toastAnimation.start()
        }
    }
}
