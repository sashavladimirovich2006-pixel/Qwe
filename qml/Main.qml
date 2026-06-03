import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Dialogs
import RainSounds

ApplicationWindow {
    id: root

    width: AppSettings.windowWidth
    height: AppSettings.windowHeight
    minimumWidth: 700
    minimumHeight: 520
    visible: true
    title: "Rain Sounds"
    color: Theme.canvasBg

    property real savedVolume: AudioManager.volume
    property bool showPlaylist: AppSettings.showPlaylist
    property bool showSleepTimer: AppSettings.showSleepTimer
    property bool showSettings: false

    // === Restore settings on startup ===
    Component.onCompleted: {
        Theme.currentTheme = AppSettings.currentTheme
        AudioManager.isLooping = AppSettings.isLooping
        AudioManager.isMuted = AppSettings.isMuted

        // Restore playlist
        var tracks = AppSettings.lastPlaylist
        for (var i = 0; i < tracks.length; i++) {
            PlaylistModel.addTrack(tracks[i])
        }
        if (AppSettings.lastPlaylistIndex >= 0 && AppSettings.lastPlaylistIndex < PlaylistModel.count) {
            PlaylistModel.currentIndex = AppSettings.lastPlaylistIndex
            var path = PlaylistModel.getFilePath(AppSettings.lastPlaylistIndex)
            if (path) {
                AudioManager.loadFile(path)
                if (AppSettings.lastPosition > 0) {
                    AudioManager.position = AppSettings.lastPosition
                }
            }
        }

        // Show tray icon
        TrayManager.show()
    }

    // === Save settings on close ===
    onClosing: function(close) {
        AppSettings.windowWidth = root.width
        AppSettings.windowHeight = root.height
        AppSettings.showPlaylist = showPlaylist
        AppSettings.showSleepTimer = showSleepTimer
        AppSettings.isLooping = AudioManager.isLooping
        AppSettings.isMuted = AudioManager.isMuted
        AppSettings.lastPosition = AudioManager.position

        // Save playlist
        var tracks = []
        for (var i = 0; i < PlaylistModel.count; i++) {
            tracks.push(PlaylistModel.getFilePath(i))
        }
        AppSettings.lastPlaylist = tracks
        AppSettings.lastPlaylistIndex = PlaylistModel.currentIndex

        AppSettings.saveAll()
    }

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
    Shortcut { sequence: "Space"; onActivated: AudioManager.togglePlayPause() }
    Shortcut { sequence: "M"; onActivated: AudioManager.isMuted = !AudioManager.isMuted }
    Shortcut { sequence: "L"; onActivated: AudioManager.isLooping = !AudioManager.isLooping }
    Shortcut {
        sequence: "Right"
        onActivated: { if (AudioManager.isLoaded) AudioManager.position = Math.min(AudioManager.position + 5000, AudioManager.duration) }
    }
    Shortcut {
        sequence: "Left"
        onActivated: { if (AudioManager.isLoaded) AudioManager.position = Math.max(AudioManager.position - 5000, 0) }
    }
    Shortcut { sequence: "Up"; onActivated: AudioManager.volume = Math.min(AudioManager.volume + 0.05, 1.0) }
    Shortcut { sequence: "Down"; onActivated: AudioManager.volume = Math.max(AudioManager.volume - 0.05, 0.0) }
    Shortcut { sequence: "P"; onActivated: showPlaylist = !showPlaylist }
    Shortcut { sequence: "T"; onActivated: showSleepTimer = !showSleepTimer }
    Shortcut { sequence: "S"; onActivated: showSettings = !showSettings }
    Shortcut { sequence: "V"; onActivated: AudioVisualizer.setActive(!AudioVisualizer.isActive) }
    Shortcut { sequence: "Ctrl+O"; onActivated: fileDialog.open() }

    // === Main Layout ===
    RowLayout {
        anchors.fill: parent
        spacing: 0

        // === Sidebar ===
        Rectangle {
            id: sidebar
            Layout.preferredWidth: showPlaylist || showSleepTimer || showSettings ? 300 : 0
            Layout.fillHeight: true
            color: Theme.panelStep1
            border.color: Theme.borderSubtle
            border.width: (showPlaylist || showSleepTimer || showSettings) ? 1 : 0
            clip: true

            Behavior on Layout.preferredWidth {
                NumberAnimation { duration: Theme.animToggle; easing.type: Easing.InOutQuad }
            }

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: Theme.spaceSm
                spacing: Theme.spaceSm
                visible: showPlaylist || showSleepTimer || showSettings

                PlaylistView {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    visible: showPlaylist
                    onTrackDoubleClicked: function(index) {
                        var path = PlaylistModel.getFilePath(index)
                        if (path) { AudioManager.loadFile(path); AudioManager.play() }
                    }
                }

                SleepTimerPanel {
                    Layout.fillWidth: true
                    Layout.preferredHeight: showSleepTimer ? 250 : 0
                    visible: showSleepTimer
                }

                ThemeSwitcher {
                    Layout.fillWidth: true
                    Layout.preferredHeight: showSettings ? 200 : 0
                    visible: showSettings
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

                // Sidebar toggle buttons
                Repeater {
                    model: [
                        { icon: "playlist.svg", prop: "playlist", shortcut: "Playlist (P)", active: showPlaylist },
                        { icon: SleepTimer.isActive ? "timer_active.svg" : "timer.svg", prop: "timer", shortcut: "Sleep Timer (T)", active: showSleepTimer },
                        { icon: "palette.svg", prop: "settings", shortcut: "Themes (S)", active: showSettings }
                    ]

                    Rectangle {
                        required property var modelData
                        Layout.preferredWidth: 40
                        Layout.preferredHeight: 40
                        radius: Theme.radiusMd
                        color: toggleMouseArea.containsMouse ? Theme.panelStep3
                              : (modelData.active ? Theme.panelStep4 : Theme.panelStep2)
                        border.color: modelData.active ? Theme.borderActive : Theme.borderDefault
                        border.width: modelData.active ? 2 : 1

                        Image {
                            anchors.centerIn: parent
                            source: "qrc:/qt/qml/RainSounds/assets/icons/" + modelData.icon
                            width: 20; height: 20
                        }

                        MouseArea {
                            id: toggleMouseArea
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: {
                                if (modelData.prop === "playlist") showPlaylist = !showPlaylist
                                else if (modelData.prop === "timer") showSleepTimer = !showSleepTimer
                                else if (modelData.prop === "settings") showSettings = !showSettings
                            }
                        }

                        scale: toggleMouseArea.pressed ? 0.95 : 1.0
                        Behavior on scale { NumberAnimation { duration: Theme.animHover; easing.type: Easing.OutBack } }
                        Behavior on color { ColorAnimation { duration: Theme.animHover } }

                        ToolTip.visible: toggleMouseArea.containsMouse
                        ToolTip.text: modelData.shortcut
                    }
                }

                // Visualizer toggle
                Rectangle {
                    Layout.preferredWidth: 40
                    Layout.preferredHeight: 40
                    radius: Theme.radiusMd
                    color: vizMouseArea.containsMouse ? Theme.panelStep3
                          : (AudioVisualizer.isActive ? Theme.panelStep4 : Theme.panelStep2)
                    border.color: AudioVisualizer.isActive ? Theme.accentRain : Theme.borderDefault
                    border.width: AudioVisualizer.isActive ? 2 : 1

                    Text {
                        anchors.centerIn: parent
                        text: "\u266B"
                        font.pixelSize: 18
                        color: AudioVisualizer.isActive ? Theme.accentRain : Theme.textSecondary
                    }

                    MouseArea {
                        id: vizMouseArea
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: AudioVisualizer.setActive(!AudioVisualizer.isActive)
                    }

                    scale: vizMouseArea.pressed ? 0.95 : 1.0
                    Behavior on scale { NumberAnimation { duration: Theme.animHover; easing.type: Easing.OutBack } }
                    Behavior on color { ColorAnimation { duration: Theme.animHover } }

                    ToolTip.visible: vizMouseArea.containsMouse
                    ToolTip.text: "Visualizer (V)"
                }

                // Open file button
                Rectangle {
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

                    // Audio Visualizer
                    SpectrumBars {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 60
                        Layout.leftMargin: Theme.spaceMd
                        Layout.rightMargin: Theme.spaceMd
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
                                if (AudioManager.isLoaded && AudioManager.duration > 0)
                                    AudioManager.position = (mouse.x / parent.width) * AudioManager.duration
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
            Text {
                text: "Space=play \u2022 P=playlist \u2022 T=timer \u2022 S=themes \u2022 V=viz \u2022 Arrows=seek/vol"
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSizeXs
                color: Theme.textTertiary
                Layout.alignment: Qt.AlignHCenter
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

    // === AudioManager connections ===
    Connections {
        target: AudioManager
        function onLoadError(error) { errorText.text = error; toastAnimation.start() }
        function onTrackEnded() {
            var nextIndex = PlaylistModel.currentIndex + 1
            if (nextIndex < PlaylistModel.count) {
                PlaylistModel.currentIndex = nextIndex
                var path = PlaylistModel.getFilePath(nextIndex)
                if (path) { AudioManager.loadFile(path); AudioManager.play() }
            }
        }
        function onPlayingChanged() {
            TrayManager.isPlaying = AudioManager.isPlaying
        }
        function onTrackNameChanged() {
            TrayManager.trackName = AudioManager.trackName
        }
    }

    // === Tray Manager connections ===
    Connections {
        target: TrayManager
        function onPlayClicked() { AudioManager.play() }
        function onPauseClicked() { AudioManager.pause() }
        function onStopClicked() { AudioManager.stop() }
        function onShowWindowClicked() {
            root.show()
            root.raise()
            root.requestActivate()
        }
        function onQuitClicked() {
            AppSettings.saveAll()
            Qt.quit()
        }
    }

    // === Sleep Timer integration ===
    Connections {
        target: SleepTimer
        function onFadeStarted() { root.savedVolume = AudioManager.volume }
        function onVolumeAdjustNeeded(fadeProgress) {
            AudioManager.volume = root.savedVolume * (1.0 - fadeProgress)
        }
        function onTimerFinished() {
            AudioManager.stop()
            AudioManager.volume = root.savedVolume
        }
        function onCancelled() { AudioManager.volume = root.savedVolume }
    }

    // === Theme persistence ===
    Connections {
        target: Theme
        function onThemeChanged() { AppSettings.currentTheme = Theme.currentTheme }
    }
}
