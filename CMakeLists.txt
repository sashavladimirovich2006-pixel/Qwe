cmake_minimum_required(VERSION 3.20)

project(RainSounds
    VERSION 1.0.0
    DESCRIPTION "A cozy rain sounds player built with Qt6 QML"
    LANGUAGES CXX
)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)

find_package(Qt6 6.5 REQUIRED COMPONENTS
    Core
    Gui
    Quick
    QuickControls2
    Multimedia
    Svg
    Widgets
)

qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(RainSounds
    src/main.cpp
    src/Logger.h
    src/Logger.cpp
)

qt_add_qml_module(RainSounds
    URI RainSounds
    VERSION 1.0
    QML_FILES
        qml/Main.qml
        qml/PlayerControls.qml
        qml/TrackInfo.qml
        qml/VolumeSlider.qml
        qml/RainBackground.qml
        qml/SleepTimerPanel.qml
        qml/PlaylistView.qml
        qml/SpectrumBars.qml
        qml/ThemeSwitcher.qml
    SOURCES
        src/AudioManager.h
        src/AudioManager.cpp
        src/Theme.h
        src/Theme.cpp
        src/SleepTimer.h
        src/SleepTimer.cpp
        src/PlaylistModel.h
        src/PlaylistModel.cpp
        src/AppSettings.h
        src/AppSettings.cpp
        src/TrayManager.h
        src/TrayManager.cpp
        src/AudioVisualizer.h
        src/AudioVisualizer.cpp
    RESOURCES
        assets/icons/play.svg
        assets/icons/pause.svg
        assets/icons/stop.svg
        assets/icons/folder.svg
        assets/icons/raindrop.svg
        assets/icons/volume.svg
        assets/icons/volume_mute.svg
        assets/icons/loop.svg
        assets/icons/loop_active.svg
        assets/icons/timer.svg
        assets/icons/timer_active.svg
        assets/icons/playlist.svg
        assets/icons/remove.svg
        assets/icons/settings.svg
        assets/icons/palette.svg
)

target_link_libraries(RainSounds PRIVATE
    Qt6::Core
    Qt6::Gui
    Qt6::Quick
    Qt6::QuickControls2
    Qt6::Multimedia
    Qt6::Svg
    Qt6::Widgets
)

target_include_directories(RainSounds PRIVATE src)

set_target_properties(RainSounds PROPERTIES
    WIN32_EXECUTABLE TRUE
    MACOSX_BUNDLE TRUE
)
