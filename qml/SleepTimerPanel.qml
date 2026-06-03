import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import RainSounds

Rectangle {
    id: root

    implicitWidth: 320
    implicitHeight: 280

    color: Theme.canvasBg
    radius: Theme.radiusLg
    border.color: Theme.borderDefault
    border.width: 1

    property bool isTimerActive: SleepTimer.isActive
    property int remainingSeconds: SleepTimer.remainingSeconds

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Theme.spaceLg
        spacing: Theme.spaceMd

        Label {
            text: qsTr("Sleep Timer")
            font.pixelSize: Theme.fontSizeLg
            font.bold: true
            color: Theme.textPrimary
            Layout.alignment: Qt.AlignHCenter
        }

        Loader {
            Layout.fillWidth: true
            Layout.fillHeight: true
            sourceComponent: root.isTimerActive ? timerRunningComponent : timerPresetsComponent
        }
    }

    Component {
        id: timerPresetsComponent

        ColumnLayout {
            spacing: Theme.spaceMd

            Label {
                text: qsTr("Stop after:")
                color: Theme.textSecondary
                font.pixelSize: Theme.fontSizeMd
                Layout.alignment: Qt.AlignHCenter
            }

            GridLayout {
                columns: 3
                rowSpacing: Theme.spaceMd
                columnSpacing: Theme.spaceMd
                Layout.alignment: Qt.AlignHCenter

                Repeater {
                    model: [5, 10, 15, 30, 45, 60]
                    delegate: Button {
                        required property int modelData

                        text: qsTr("%1 min").arg(modelData)
                        implicitWidth: 90
                        implicitHeight: 44

                        background: Rectangle {
                            radius: Theme.radiusMd
                            color: parent.hovered ? Theme.panelStep3 : Theme.panelStep2
                            border.color: Theme.borderDefault
                            border.width: 1
                        }

                        contentItem: Text {
                            text: parent.text
                            font.pixelSize: Theme.fontSizeMd
                            color: Theme.textPrimary
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                        }

                        onClicked: SleepTimer.start(modelData)
                    }
                }
            }
        }
    }

    Component {
        id: timerRunningComponent

        ColumnLayout {
            spacing: Theme.spaceLg

            Item {
                Layout.alignment: Qt.AlignHCenter
                implicitWidth: 120
                implicitHeight: 120

                Rectangle {
                    anchors.fill: parent
                    radius: width / 2
                    color: "transparent"
                    border.color: Theme.panelStep2
                    border.width: 8
                }

                Canvas {
                    id: progressCanvas
                    anchors.fill: parent

                    property real progress: root.remainingSeconds > 0 && SleepTimer.totalSeconds > 0
                        ? root.remainingSeconds / SleepTimer.totalSeconds : 0

                    onProgressChanged: requestPaint()

                    onPaint: {
                        var ctx = getContext("2d")
                        ctx.reset()

                        var centerX = width / 2
                        var centerY = height / 2
                        var radius = width / 2 - 8

                        ctx.beginPath()
                        ctx.arc(centerX, centerY, radius,
                                -Math.PI / 2,
                                -Math.PI / 2 + (2 * Math.PI * progress),
                                false)
                        ctx.lineWidth = 8
                        ctx.strokeStyle = Theme.accentPrimary
                        ctx.lineCap = "round"
                        ctx.stroke()
                    }
                }

                Label {
                    anchors.centerIn: parent
                    text: {
                        var mins = Math.floor(root.remainingSeconds / 60)
                        var secs = root.remainingSeconds % 60
                        return mins + ":" + (secs < 10 ? "0" : "") + secs
                    }
                    font.pixelSize: Theme.fontSizeXl
                    font.bold: true
                    color: Theme.textPrimary
                }
            }

            Label {
                text: {
                    if (root.remainingSeconds <= 30 && root.remainingSeconds > 0) {
                        return qsTr("Fading out...")
                    }
                    return qsTr("Timer active")
                }
                color: root.remainingSeconds <= 30 ? Theme.accentWarm : Theme.textSecondary
                font.pixelSize: Theme.fontSizeMd
                Layout.alignment: Qt.AlignHCenter
            }

            Button {
                text: qsTr("Cancel Timer")
                Layout.alignment: Qt.AlignHCenter
                implicitWidth: 140
                implicitHeight: 40

                background: Rectangle {
                    radius: Theme.radiusMd
                    color: parent.hovered ? "#d08080" : Theme.accentDanger
                }

                contentItem: Text {
                    text: parent.text
                    font.pixelSize: Theme.fontSizeMd
                    color: "white"
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }

                onClicked: SleepTimer.cancel()
            }
        }
    }
}
