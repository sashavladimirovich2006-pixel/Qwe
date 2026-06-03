import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import RainSounds

Rectangle {
    id: root

    implicitWidth: 300
    implicitHeight: 200

    color: Theme.canvasBg
    radius: Theme.radiusLg
    border.color: Theme.borderDefault
    border.width: 1

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Theme.spaceMd
        spacing: Theme.spaceMd

        Text {
            text: qsTr("Theme")
            font.family: Theme.fontFamily
            font.pixelSize: Theme.fontSizeLg
            font.bold: true
            color: Theme.textPrimary
            Layout.alignment: Qt.AlignHCenter
        }

        GridLayout {
            columns: 2
            rowSpacing: Theme.spaceMd
            columnSpacing: Theme.spaceMd
            Layout.alignment: Qt.AlignHCenter

            Repeater {
                model: Theme.availableThemes
                delegate: Rectangle {
                    required property string modelData
                    required property int index

                    property bool isSelected: modelData === Theme.currentTheme

                    implicitWidth: 120
                    implicitHeight: 60
                    radius: Theme.radiusMd
                    color: themeMouseArea.containsMouse ? Theme.panelStep3 : Theme.panelStep2
                    border.color: isSelected ? Theme.accentPrimary : Theme.borderDefault
                    border.width: isSelected ? 2 : 1

                    ColumnLayout {
                        anchors.centerIn: parent
                        spacing: 2

                        // Color preview dots
                        RowLayout {
                            Layout.alignment: Qt.AlignHCenter
                            spacing: 4
                            Repeater {
                                model: getPreviewColors(modelData)
                                Rectangle {
                                    width: 12
                                    height: 12
                                    radius: 6
                                    color: model.modelData
                                }
                            }
                        }

                        Text {
                            text: modelData
                            font.family: Theme.fontFamily
                            font.pixelSize: Theme.fontSizeSm
                            font.weight: isSelected ? Font.DemiBold : Font.Normal
                            color: isSelected ? Theme.accentPrimary : Theme.textPrimary
                            Layout.alignment: Qt.AlignHCenter
                        }
                    }

                    MouseArea {
                        id: themeMouseArea
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: {
                            Theme.currentTheme = modelData
                            AppSettings.currentTheme = modelData
                        }
                    }

                    scale: themeMouseArea.pressed ? 0.95 : (themeMouseArea.containsMouse ? 1.02 : 1.0)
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

    function getPreviewColors(themeName) {
        if (themeName === "Cozy") return ["#7cb8a0", "#a8a0d0", "#c4a882"]
        if (themeName === "Mica Alt") return ["#60a5fa", "#a78bfa", "#fbbf24"]
        if (themeName === "Blackout") return ["#4ade80", "#c084fc", "#fb923c"]
        if (themeName === "RGB") return ["#ff00ff", "#00ffff", "#ffff00"]
        return ["#888888", "#888888", "#888888"]
    }
}
