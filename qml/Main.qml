import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Dialogs
import RainSounds

ApplicationWindow {
    id: root

    width: 800
    height: 620
    minimumWidth: 700
    minimumHeight: 520
    visible: true
    title: "Rain Sounds"
    color: Theme.canvasBg

    property real savedVolume: 0.7
    property bool showPlaylist: false
    property bool showSleepTimer: false

    // === File Dialog ===
    FileDialog {
        id: fileDialog
        title: "Select an audio file"
        nameFilters: ["Audio files (*.mp3 *.wav *.ogg *.flac *.aac *.m4a *.wma)", "All files (*)"]
        onAccepted: {
            var path = selectedFile.toString()
            if (path.startsWith("file:///")) path = path.substring(8)
            PlaylistModel.addTrack(path)
            if (PlaylistModel.count === 1) {
                AudioManager.loadFile(path)
            }
        }
    }

    // === Keyboard Shortcuts ===
    Shortcut {
        sequence: "Space"
        onActivated: AudioManager.togglePlayPause()
    }
    Shortcut {
        sequence: "M"
        onActivated: AudioManager.isMuted = !AudioManager.isMuted
    }
    Shortcut {
        sequence: "L"
        onActivated: AudioManager.isLooping = !AudioManager.isLooping
    }
    Shortcut {
        sequence: "Right"
        onActivated: {
            if (AudioManager.isLoaded) {
                AudioManager.position = Math.min(AudioManager.position + 5000, AudioManager.duration)
            }
        }
    }
    Shortcut {
        sequence: "Left"
        onActivated: {
            if (AudioManager.isLoaded) {
                AudioManager.position = Math.max(AudioManager.position - 5000, 0)
            }
        }
    }
    Shortcut {
        sequence: "Up"
        onActivated: AudioManager.volume = Math.min(AudioManager.volume + 0.05, 1.0)
    }
    Shortcut {
        sequence: "Down"
        onActivated: AudioManager.volume = Math.max(AudioManager.volume - 0.05, 0.0)
    }
    Shortcut {
        sequence: "P"
        onActivated: showPlaylist = !showPlaylist
    }
    Shortcut {
        sequence: "T"
        onActivated: showSleepTimer = !showSleepTimer
    }
    Shortcut {
        sequence: "Ctrl+O"
        onActivated: fileDialog.open()
    }

    // === Main Layout ===
    RowLayout {
        anchors.fill: parent
        spacing: 0

        // === Sidebar (Playlist + Sleep Timer) ===
        Rectangle {
            id: sidebar
            Layout.preferredWidth: showPlaylist || showSleepTimer ? 300 : 0
            Layout.fillHeight: true
            color: Theme.panelStep1
            border.color: Theme.borderSubtle
            border.width: showPlaylist || showSleepTimer ? 1 : 0
            clip: true

            Behavior on Layout.preferredWidth {
                NumberAnimation { duration: Theme.animToggle; easing.type: Easing.InOutQuad }
            }

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: Theme.spaceSm
                spacing: Theme.spaceSm
                visible: showPlaylist || showSleepTimer

                // Playlist section
                PlaylistView {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    visible: showPlaylist

                    onTrackDoubleClicked: function(index) {
                        var path = PlaylistModel.getFilePath(index)
                        if (path) {
                            AudioManager.loadFile(path)
                            AudioManager.play()
                        }
                    }
                }

                // Sleep Timer section
                SleepTimerPanel {
                    Layout.fillWidth: true
                    Layout.preferredHeight: showSleepTimer ? 250 : 0
                    visible: showSleepTimer
                }
            }
        }

        // === Main Player Area ===
        ColumnLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.margins: Theme.spaceLg
            spacing: Theme.spaceMd

            // === Header ===
            RowLayout {
                Layout.fillWidth: true
                Layout.topMargin: Theme.spaceMd

                Text {
                    text: "Rain Sounds"
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.fontSizeLg
                    font.weight: Font.DemiBold
                    color: Theme.textPrimary
                    Layout.fillWidth: true
                }

                // Playlist toggle button
                Rectangle {
                    id: playlistBtn
                    Layout.preferredWidth: 40
                    Layout.preferredHeight: 40
                    radius: Theme.radiusMd
                    color: playlistMouseArea.containsMouse ? Theme.panelStep3
                          : (showPlaylist ? Theme.panelStep4 : Theme.panelStep2)
                    border.color: showPlaylist ? Theme.borderActive : Theme.borderDefault
                    border.width: 1

                    Image {
                        anchors.centerIn: parent
                        source: "qrc:/qt/qml/RainSounds/assets/icons/playlist.svg"
                        width: 20; height: 20
                    }

                    MouseArea {
                        id: playlistMouseArea
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: showPlaylist = !showPlaylist
                    }

                    scale: playlistMouseArea.pressed ? 0.95 : 1.0
                    Behavior on scale { NumberAnimation { duration: Theme.animHover; easing.type: Easing.OutBack } }
                    Behavior on color { ColorAnimation { duration: Theme.animHover } }

                    ToolTip.visible: playlistMouseArea.containsMouse
                    ToolTip.text: "Playlist (P)"
                }

                // Sleep Timer toggle button
                Rectangle {
                    id: timerBtn
                    Layout.preferredWidth: 40
                    Layout.preferredHeight: 40
                    radius: Theme.radiusMd
                    color: timerMouseArea.containsMouse ? Theme.panelStep3
                          : (showSleepTimer ? Theme.panelStep4 : Theme.panelStep2)
                    border.color: showSleepTimer ? Theme.borderActive
                               : (SleepTimer.isActive ? Theme.accentSecondary : Theme.borderDefault)
                    border.width: SleepTimer.isActive ? 2 : 1

                    Image {
                        anchors.centerIn: parent
                        source: SleepTimer.isActive
                                ? "qrc:/qt/qml/RainSounds/assets/icons/timer_active.svg"
                                : "qrc:/qt/qml/RainSounds/assets/icons/timer.svg"
                        width: 20; height: 20
                    }

                    MouseArea {
                        id: timerMouseArea
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: showSleepTimer = !showSleepTimer
                    }

                    scale: timerMouseArea.pressed ? 0.95 : 1.0
                    Behavior on scale { NumberAnimation { duration: Theme.animHover; easing.type: Easing.OutBack } }
                    Behavior on color { ColorAnimation { duration: Theme.animHover } }

                    ToolTip.visible: timerMouseArea.containsMouse
                    ToolTip.text: SleepTimer.isActive
                        ? "Sleep Timer: " + Math.floor(SleepTimer.remainingSeconds / 60) + ":" + (SleepTimer.remainingSeconds % 60).toString().padStart(2, '0')
                        : "Sleep Timer (T)"
                }

                // Open file button
                Rectangle {
                    id: openBtn
                    Layout.preferredWidth: 100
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
                            width: 18; height: 18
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
                    Behavior on scale { NumberAnimation { duration: Theme.animHover; easing.type: Easing.OutBack } }
                    Behavior on color { ColorAnimation { duration: Theme.animHover } }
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

                RainBackground { anchors.fill: parent }

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: Theme.spaceLg
                    spacing: Theme.spaceMd

                    Item { Layout.fillHeight: true; Layout.preferredHeight: 20 }

                    TrackInfo {
                        Layout.fillWidth: true
                        Layout.alignment: Qt.AlignHCenter
                    }

                    // Progress Bar
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 6
                        Layout.leftMargin: Theme.spaceSm
                        Layout.rightMargin: Theme.spaceSm
                        radius: 3
                        color: Theme.panelStep3

                        Rectangle {
                            width: (AudioManager.isLoaded && AudioManager.duration > 0)
                                   ? (AudioManager.position / AudioManager.duration) * parent.width : 0
                            height: parent.height
                            radius: 3
                            color: Theme.accentPrimary
                            Behavior on width { NumberAnimation { duration: 100 } }
                        }

                        MouseArea {
                            anchors.fill: parent
                            anchors.margins: -8
                            cursorShape: Qt.PointingHandCursor
                            onClicked: (mouse) => {
                                if (AudioManager.isLoaded && AudioManager.duration > 0) {
                                    AudioManager.position = (mouse.x / parent.width) * AudioManager.duration
                                }
                            }
                        }
                    }

                    PlayerControls {
                        Layout.fillWidth: true
                        Layout.alignment: Qt.AlignHCenter
                        implicitWidth: 300
                        implicitHeight: 64
                    }

                    VolumeSlider {
                        Layout.fillWidth: true
                        Layout.leftMargin: Theme.spaceXl
                        Layout.rightMargin: Theme.spaceXl
                        Layout.bottomMargin: Theme.spaceSm
                    }

                    Item { Layout.fillHeight: true; Layout.preferredHeight: 10 }
                }
            }

            // === Footer ===
            RowLayout {
                Layout.alignment: Qt.AlignHCenter
                spacing: Theme.spaceMd

                Text {
                    text: "Load audio to start • Space=play • P=playlist • T=timer"
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.fontSizeXs
                    color: Theme.textTertiary
                    Layout.alignment: Qt.AlignHCenter
                }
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

    // === Connections ===
    Connections {
        target: AudioManager
        function onLoadError(error) {
            errorText.text = error
            toastAnimation.start()
        }
        function onTrackEnded() {
            // Auto-play next track from playlist
            var nextIndex = PlaylistModel.currentIndex + 1
            if (nextIndex < PlaylistModel.count) {
                PlaylistModel.currentIndex = nextIndex
                var path = PlaylistModel.getFilePath(nextIndex)
                if (path) {
                    AudioManager.loadFile(path)
                    AudioManager.play()
                }
            }
        }
    }

    // === Sleep Timer fade-out integration ===
    Connections {
        target: SleepTimer
        function onFadeStarted() {
            root.savedVolume = AudioManager.volume
        }
        function onVolumeAdjustNeeded(fadeProgress) {
            AudioManager.volume = root.savedVolume * (1.0 - fadeProgress)
        }
        function onTimerFinished() {
            AudioManager.stop()
            AudioManager.volume = root.savedVolume
        }
        function onCancelled() {
            AudioManager.volume = root.savedVolume
        }
    }
}
