import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Dialogs
import RainSounds

Rectangle {
    id: root

    color: Theme.canvasBg
    radius: Theme.radiusLg
    border.color: Theme.borderDefault
    border.width: 1

    signal trackDoubleClicked(int index)

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Theme.spaceMd
        spacing: Theme.spaceSm

        // Header
        RowLayout {
            Layout.fillWidth: true
            spacing: Theme.spaceSm

            Text {
                text: qsTr("Playlist")
                font.pixelSize: Theme.fontSizeLg
                font.bold: true
                color: Theme.textPrimary
                Layout.fillWidth: true
            }

            Text {
                text: qsTr("%1 tracks").arg(PlaylistModel.count)
                font.pixelSize: Theme.fontSizeSm
                color: Theme.textSecondary
            }

            Button {
                text: "+"
                implicitWidth: 32
                implicitHeight: 32
                font.pixelSize: Theme.fontSizeLg
                font.bold: true

                background: Rectangle {
                    radius: Theme.radiusSm
                    color: parent.hovered ? "#8cc8b0" : Theme.accentPrimary
                }

                contentItem: Text {
                    text: parent.text
                    font: parent.font
                    color: "white"
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }

                onClicked: fileDialog.open()
            }

            Button {
                text: qsTr("Clear")
                implicitHeight: 32
                font.pixelSize: Theme.fontSizeSm
                enabled: PlaylistModel.count > 0

                background: Rectangle {
                    radius: Theme.radiusSm
                    color: parent.hovered ? "#d08080" : Theme.accentDanger
                }

                contentItem: Text {
                    text: parent.text
                    font: parent.font
                    color: "white"
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }

                onClicked: PlaylistModel.clear()
            }
        }

        // Playlist
        ListView {
            id: playlistView
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            spacing: Theme.spaceXs

            model: PlaylistModel

            delegate: Rectangle {
                id: trackDelegate
                required property int index
                required property string name
                required property string filePath

                width: ListView.view.width
                height: 48
                radius: Theme.radiusSm

                property bool isCurrent: PlaylistModel.currentIndex === index

                color: {
                    if (isCurrent) return Qt.rgba(0.49, 0.72, 0.63, 0.15)
                    if (mouseArea.containsMouse) return Theme.panelStep3
                    return Theme.panelStep2
                }

                border.color: isCurrent ? Theme.accentPrimary : "transparent"
                border.width: isCurrent ? 2 : 0

                RowLayout {
                    anchors.fill: parent
                    anchors.margins: Theme.spaceSm
                    spacing: Theme.spaceSm

                    Text {
                        text: isCurrent ? "\u25B6" : (index + 1).toString()
                        font.pixelSize: isCurrent ? Theme.fontSizeMd : Theme.fontSizeSm
                        font.bold: isCurrent
                        color: isCurrent ? Theme.accentPrimary : Theme.textSecondary
                        Layout.preferredWidth: 32
                        horizontalAlignment: Text.AlignHCenter
                    }

                    Text {
                        text: name
                        font.pixelSize: Theme.fontSizeMd
                        color: isCurrent ? Theme.accentPrimary : Theme.textPrimary
                        elide: Text.ElideRight
                        Layout.fillWidth: true
                    }

                    Button {
                        implicitWidth: 28
                        implicitHeight: 28
                        visible: mouseArea.containsMouse || isCurrent

                        background: Rectangle {
                            radius: Theme.radiusSm
                            color: parent.hovered ? "#d08080" : Theme.accentDanger
                        }

                        contentItem: Text {
                            text: "\u00D7"
                            font.pixelSize: Theme.fontSizeLg
                            font.bold: true
                            color: "white"
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                        }

                        onClicked: PlaylistModel.removeTrack(index)
                    }
                }

                MouseArea {
                    id: mouseArea
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: {
                        PlaylistModel.currentIndex = index
                    }
                    onDoubleClicked: {
                        PlaylistModel.currentIndex = index
                        root.trackDoubleClicked(index)
                    }
                }
            }

            Text {
                anchors.centerIn: parent
                text: qsTr("No tracks yet\nClick + to add")
                font.pixelSize: Theme.fontSizeMd
                color: Theme.textSecondary
                horizontalAlignment: Text.AlignHCenter
                visible: PlaylistModel.count === 0
            }
        }
    }

    FileDialog {
        id: fileDialog
        title: qsTr("Add Audio Files")
        nameFilters: [
            qsTr("Audio files (*.mp3 *.wav *.ogg *.flac *.aac *.m4a)"),
            qsTr("All files (*)")
        ]

        onAccepted: {
            var path = selectedFile.toString()
            if (path.startsWith("file:///")) {
                path = path.substring(8)
            }
            PlaylistModel.addTrack(path)
        }
    }
}
