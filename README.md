# 🌧️ Rain Sounds — Cozy Audio Player

> A beautiful, cozy desktop application for listening to rain sounds and ambient audio, built with **C++** and **Qt 6 QML**.

![Version](https://img.shields.io/badge/version-1.0.0-green)
![Qt](https://img.shields.io/badge/Qt-6.11.1-41CD52)
![License](https://img.shields.io/badge/license-MIT-blue)

---

## 📋 Table of Contents

- [Overview](#-overview)
- [Features](#-features)
- [Architecture](#-architecture)
- [Design Philosophy](#-design-philosophy)
- [Technology Stack](#-technology-stack)
- [Project Structure](#-project-structure)
- [Development Steps (Detailed)](#-development-steps-detailed)
- [Building](#-building)
- [Future Plans](#-future-plans)

---

## 🎯 Overview

Rain Sounds is a minimalist desktop audio player designed specifically for ambient sound listening — rain, nature, lo-fi, white noise, or any audio file. The application prioritizes **visual comfort**, **smooth animations**, and a **cozy atmosphere** that encourages relaxation.

The project is built following modern software engineering principles:
- **Separation of Concerns**: C++ backend handles audio logic; QML handles UI declaratively
- **Type-safe bindings**: Using Qt 6's Q_PROPERTY system with explicit types
- **Comprehensive logging**: Every action is logged for easy debugging
- **SVG-first graphics**: All icons are vector-based for crisp rendering at any DPI

---

## ✨ Features

| Feature | Description |
|---------|-------------|
| 🎵 Multi-format audio | Supports MP3, WAV, OGG, FLAC, AAC, M4A, WMA |
| ▶️ Full playback control | Play, pause, stop, seek, volume, mute |
| 🔁 Loop mode | Infinite loop for continuous ambient listening |
| 🌧️ Animated rain | Dynamic raindrop animation that reacts to playback state |
| 🎨 Cozy dark theme | Luminance-stacked dark surfaces with warm accent colors |
| 📝 Detailed logging | Full log file at `%APPDATA%/Qwe/rainsounds.log` |
| 🖱️ Clickable progress bar | Drag or click to seek to any position |
| ⚡ Qt 6 optimizations | Uses modern QML patterns (QML_ELEMENT, QML_SINGLETON) |
| 🎶 Playlist | Add/remove tracks, auto-play next, drag reordering |
| 🌙 Sleep Timer | 5-60 min presets, smooth 30s fade-out, auto-stop |
| ⌨️ Keyboard shortcuts | Space, arrows, M, L, P, T, S, V, Ctrl+O |
| 📂 Collapsible sidebar | Playlist, Sleep Timer and Theme panels with smooth animations |
| 🎨 Theme Switcher | 4 themes: Cozy, Mica Alt, Blackout, RGB |
| 📊 Audio Visualizer | Animated spectrum bars with smooth attack/release |
| 📌 System Tray | Tray icon with play/pause/stop/quit, click to show window |
| 💾 Settings Persistence | Volume, loop, theme, playlist, window size saved between sessions |

---

## 🏗️ Architecture

```
┌─────────────────────────────────────┐
│            QML Frontend              │
│  ┌──────────┐  ┌──────────────────┐ │
│  │  Main.qml│  │ Theme.qml        │ │
│  │  (root)  │  │ (design tokens)  │ │
│  └────┬─────┘  └──────────────────┘ │
│       │          ┌──────────────┐    │
│       ├──────────┤ TrackInfo    │    │
│       │          │ PlayerCtrl   │    │
│       │          │ VolumeSlider │    │
│       │          │ RainBg       │    │
│       │          └──────────────┘    │
│       │ C++ context property        │
├───────┴─────────────────────────────┤
│          C++ Backend                 │
│  ┌──────────────┐  ┌─────────────┐  │
│  │ AudioManager │  │   Logger     │  │
│  │ (QMediaPlayer│  │  (singleton) │  │
│  │  +QAudioOut) │  │              │  │
│  └──────────────┘  └─────────────┘  │
└─────────────────────────────────────┘
```

### Key Design Decisions

1. **Context Property Bridge**: `audioManager` is exposed to QML via `engine.rootContext()->setContextProperty()`. This gives all QML files direct access to audio state without manual plumbing.

2. **Singleton Logger**: Using the Singleton pattern ensures a single log file handle across the entire application, with mutex-protected writes for thread safety.

3. **QML Module System**: Using `qt_add_qml_module()` for Qt 6's modern module system — this enables AOT compilation of QML into C++ for maximum performance.

---

## 🎨 Design Philosophy

The visual design is based on principles from modern premium GUI engineering:

### Luminance Stacking
Instead of flat dark colors, surfaces are layered from darkest (canvas) to lightest (modal panels), creating natural depth without shadows:
- Canvas: `#141218` (deep dark with warm undertone)
- Panel Step 1: `#1c1a22`
- Panel Step 2: `#24222c`
- Panel Step 3: `#2c2a36`
- Panel Step 4: `#343240`

### "Borders as Light"
Instead of solid color borders, we use semi-transparent white overlays (`rgba(255,255,255, 0.04–0.14)`) that adapt to any surface brightness — a technique from Linear's design system.

### Saaffer's Micro-interaction Timings
- **200ms**: Hover feedback (instant, responsive)
- **400ms**: Toggle transitions (visible but quick)
- **600ms**: Confirmation animations (triumph moments)

### Spring-like Easing
Using `Easing.OutBack` for button press animations creates a subtle "overshoot" that gives interactive elements a physical, tactile quality.

### Animated Rain Background
When audio plays, raindrop opacity increases and a subtle center glow pulses — creating a synesthetic connection between sound and visuals.

---

## 🛠️ Technology Stack

| Component | Technology | Why |
|-----------|-----------|-----|
| Language | C++17 | Performance, Qt 6 requirement |
| UI Framework | Qt 6 QML | Declarative UI, smooth animations |
| Audio Engine | Qt Multimedia (QMediaPlayer) | Cross-platform, supports all major formats |
| Build System | CMake 3.20+ | Qt 6's official build system |
| Graphics | SVG icons | Resolution-independent, small file size |
| Style | Qt Quick Controls Material | Modern Material Design base, fully customizable |
| Logging | Custom Logger (QFile + QTextStream) | Lightweight, file-based, mutex-safe |

---

## 📁 Project Structure

```
Qwe/
├── CMakeLists.txt          # Build configuration (Qt 6 modules, resources, QML files)
├── README.md               # This file
├── .gitignore              # Git ignore rules
│
├── src/                    # C++ source code
│   ├── main.cpp            # Application entry point, QML engine setup
│   ├── AudioManager.h      # Audio playback class header (Q_PROPERTY declarations)
│   ├── AudioManager.cpp    # Audio playback implementation
│   ├── Logger.h            # Logging system header (Singleton pattern)
│   └── Logger.cpp          # Logging implementation (file + console output)
│
├── qml/                    # QML user interface files
│   ├── Main.qml            # Root window: layout, file dialog, error toast
│   ├── Theme.qml           # Design tokens: colors, spacing, animation timings
│   ├── PlayerControls.qml  # Play/pause/stop/loop buttons
│   ├── TrackInfo.qml       # Track name display + time counter
│   ├── VolumeSlider.qml    # Volume slider + mute toggle
│   └── RainBackground.qml  # Animated raindrops + ambient glow
│
└── assets/
    └── icons/              # SVG vector icons
        ├── play.svg        # Play button (green gradient)
        ├── pause.svg       # Pause button (purple gradient)
        ├── stop.svg        # Stop button (warm red)
        ├── folder.svg      # Open file button (warm gold)
        ├── raindrop.svg    # App icon / track indicator (blue gradient)
        ├── volume.svg      # Volume icon (green)
        ├── volume_mute.svg # Muted volume icon (red)
        ├── loop.svg        # Loop icon (inactive, gray)
        └── loop_active.svg # Loop icon (active, green)
```

---

## 📝 Development Steps (Detailed)

### Step 1: Project Scaffolding

**What we did**: Created the foundational project structure.

**CMakeLists.txt** is the heart of the build system. Key decisions:

- **`find_package(Qt6 6.5 REQUIRED COMPONENTS ...)`** — We explicitly list every Qt module we need. This is better than a blanket `find_package(Qt6)` because it makes dependencies visible and prevents accidentally using modules we didn't intend to.

- **Modules chosen**:
  - `Core`: Fundamental Qt types (QObject, QString, signals/slots)
  - `Gui`: Window system, painting primitives
  - `Quick`: QML engine and scene graph
  - `QuickControls2`: Pre-built UI controls (Slider, etc.)
  - `Multimedia`: QMediaPlayer and QAudioOutput for audio playback
  - `Svg`: SVG image rendering in QML

- **`qt_standard_project_setup(REQUIRES 6.5)`** — This macro sets up AUTOMOC, AUTORCC, and QML module infrastructure automatically. It's the modern Qt 6 way.

- **`qt_add_qml_module()`** — This is the key Qt 6 command that:
  - Registers our QML files under the `RainSounds` URI
  - Embeds SVG resources into the binary
  - Enables AOT compilation of QML to C++
  - Generates proper `qmldir` files

- **`WIN32_EXECUTABLE TRUE`** — On Windows, this prevents a console window from appearing alongside the GUI.

- **`.gitignore`** — Carefully configured to exclude build artifacts, IDE files, compiled binaries, and log files while keeping source code tracked.

---

### Step 2: C++ Logger System

**Why a custom logger instead of just `qDebug()`?**

- `qDebug()` only outputs to console — if the app crashes or the user reports a bug, we have no record
- A file-based logger with timestamps and severity levels makes debugging dramatically easier
- The log file lives in `%APPDATA%/Qwe/rainsounds.log` — a standard location that's easy to find

**Design decisions:**

- **Singleton pattern**: `Logger::instance()` ensures exactly one logger exists. The constructor opens the log file in append mode, so previous sessions' logs are preserved.

- **Thread safety**: `QMutex` protects concurrent writes. Even though Qt's main thread is single-threaded for UI, audio callbacks may come from worker threads.

- **Macro shortcuts**: `LOG_DEBUG()`, `LOG_INFO()`, `LOG_WARNING()`, `LOG_ERROR()` provide clean one-liner logging calls throughout the codebase.

- **Dual output**: Every log entry goes to both the file AND the Qt logging system (`qDebug()`/`qWarning()`/`qCritical()`), so developers see output in the IDE console during development.

- **Timestamp format**: `yyyy-MM-dd hh:mm:ss.zzz` — millisecond precision helps correlate events with UI animations or audio glitches.

---

### Step 3: C++ AudioManager Backend

**The core audio engine** — wraps Qt Multimedia's `QMediaPlayer` + `QAudioOutput` with a clean, QML-friendly API.

**Why separate this from QML?**
Following the principle of separating UI from business logic: QML is declarative and great for visual layout, but audio control logic (state management, error handling, format validation) is better in strongly-typed C++.

**Q_PROPERTY declarations** — Each property exposed to QML:
- Uses explicit types (`bool`, `qreal`, `qint64`, `QString`) — never `var`. This enables Qt 6's compiler to generate optimized C++ bindings instead of falling back to slow QVariant wrappers.
- `NOTIFY` signals enable reactive QML bindings — when `isPlaying` changes, the UI updates automatically.

**Audio loading flow:**
1. User clicks "Open" → QML opens `FileDialog`
2. `FileDialog::onAccepted` → calls `audioManager.loadFile(path)`
3. `loadFile()` validates: file exists, format is supported (mp3/wav/ogg/flac/aac/m4a/wma)
4. Sets `QMediaPlayer::source` to the local file URL
5. Emits `loadedChanged` and `trackNameChanged` signals
6. QML bindings automatically update the UI

**Loop implementation**: Instead of using Qt's built-in loop count (which has known issues with some backends), we handle looping manually in `onMediaStatusChanged`. When `EndOfMedia` is reached and looping is enabled, we seek to position 0 and play again. This gives reliable, gap-minimized looping.

**Error handling**: `QMediaPlayer::errorOccurred` signal is connected to our handler, which logs the error and emits `loadError()` to trigger the QML error toast.

---

### Step 4: SVG Icons

**Why SVG over PNG?**
- **Infinite scalability**: Crisp on 4K monitors, Retina displays, and any DPI
- **Small file size**: SVGs are typically 50-80% smaller than equivalent PNGs
- **Easy to modify**: Colors and shapes are defined as XML, trivial to theme

**Icon design language:**
- **Play**: Green gradient (`#7cb8a0` → `#4a9e7e`) — nature, growth, "go"
- **Pause**: Purple gradient (`#a8a0d0` → `#8078b8`) — calm, rest
- **Stop**: Warm red (`#c07070`) — clear "halt" signal without being aggressive
- **Folder**: Warm gold (`#c4a882`) — inviting, cozy
- **Raindrop**: Blue gradient with radial shine — the app's identity
- **Volume**: Soft green (`#a0c4b8`) — gentle, non-distracting
- **Volume Mute**: Red (`#c07070`) — matches stop color for "disabled" state
- **Loop (inactive/active)**: Gray (`#8a8a9a`) vs Green (`#7cb8a0`) — clear toggle feedback

All icons use `stroke-linecap: round` and `stroke-linejoin: round` for a soft, friendly aesthetic.

---

### Step 5: QML Theme System (Theme.qml)

**Why a centralized theme singleton?**

Having design tokens in one place means:
- Changing a color updates the entire app
- Animation timings are consistent across all components
- Spacing and radius values follow a predictable scale

**Token categories:**
- **Surface colors** (6 levels of luminance stacking)
- **Accent colors** (5 functional colors: primary, secondary, warm, rain, danger)
- **Text colors** (3 levels of hierarchy: primary, secondary, tertiary)
- **Border colors** (3 levels using rgba white overlays)
- **Spacing tokens** (6 sizes: xs=4, sm=8, md=16, lg=24, xl=32, xxl=48)
- **Radius tokens** (5 sizes for consistent rounded corners)
- **Animation durations** (3 speeds based on Saaffer's micro-interaction research)
- **Typography** (font family, 7 size levels)

The `pragma Singleton` declaration makes `Theme` accessible from any QML file without explicit imports.

---

### Step 6: QML Components

#### Main.qml — The Root Window
- **FileDialog**: Configured with audio format filters. The path is stripped of `file:///` prefix before passing to C++.
- **Layout**: Vertical column with header, player card, and footer hint.
- **Error Toast**: Animated notification that slides in when audio loading fails, auto-hides after 3 seconds.
- **Connections**: Listens to `audioManager.loadError` signal to display error messages.

#### PlayerControls.qml — Playback Buttons
- **Hero play/pause button** (64px): Gradient fill, glow effect via `layer.effect`, spring overshoot animation on press.
- **Stop button** (44px): Secondary importance, subtle border, scales down on press.
- **Loop toggle** (44px): Swaps icon source between active/inactive states.
- Disabled states reduce opacity to 0.3 when no track is loaded.

#### TrackInfo.qml — Now Playing Display
- Animated raindrop icon that rocks gently during playback.
- Track name with `ElideMiddle` for long filenames.
- Time counter showing `position / duration` in `M:SS` format.

#### VolumeSlider.qml — Audio Control
- Custom-styled `Slider` with themed track and handle.
- Handle scales up on hover/press with spring easing.
- Mute button toggles `audioManager.isMuted`.

#### RainBackground.qml — Ambient Animation
- 25 raindrops falling at randomized speeds (2-5 seconds).
- Opacity responds to playback state: bright during playback, dim when paused.
- Subtle radial gradient glow in the center that intensifies during playback.

---

### Step 7: main.cpp — Application Bootstrap

The entry point follows Qt 6 best practices:

1. **`QGuiApplication`** (not `QApplication`): We don't need QtWidgets, so the lighter QGuiApplication is appropriate.
2. **Application metadata**: Name, organization, and version are set for settings storage and window identification.
3. **Material style**: `QQuickStyle::setStyle("Material")` provides a modern base for Qt Quick Controls.
4. **Context property**: `audioManager` is injected into the QML context, making it globally accessible.
5. **Error handling**: `objectCreationFailed` connection catches QML loading errors.
6. **Logging**: Every major lifecycle event is logged for debugging.

---

## 🔨 Building

### Prerequisites
- **Qt 6.5+** (we use 6.11.1) with Qt Multimedia, Qt SVG, Qt Quick Controls 2
- **CMake 3.20+** (bundled with Qt at `D:\Aps\Qt\Tools\CMake_64`)
- **Ninja** (bundled with Qt at `D:\Aps\Qt\Tools\Ninja`)
- **Visual Studio 2022+** with C++ workload (MSVC 19.30+ required by Qt 6.11)

### Build Commands

```bash
# Initialize MSVC environment (from Developer Command Prompt or manually):
call "C:\Program Files\Microsoft Visual Studio\18\Community\VC\Auxiliary\Build\vcvarsall.bat" x64

# Configure
cmake -B build -G Ninja -DCMAKE_PREFIX_PATH="D:/Aps/Qt/6.11.1/msvc2022_64"

# Build
cmake --build build

# Run
.\build\RainSounds.exe
```

### Building with Qt Creator
1. Open `CMakeLists.txt` in Qt Creator
2. Select the `Desktop Qt 6.11.1 MSVC 2022 64-bit` kit
3. Click Run (Ctrl+R)

---

## 🚀 Future Plans

Ideas for expanding the project:

- **📂 Playlist support** — Load multiple tracks and switch between them
- **🎛️ Equalizer** — Adjust bass/treble for different rain textures
- **🌙 Sleep timer** — Auto-fade and stop after a set duration
- **🔀 Crossfade** — Smooth transition between tracks
- **🌊 Ambient presets** — Built-in rain, thunder, ocean, forest sounds
- **⌨️ Keyboard shortcuts** — Space for play/pause, arrows for seek
- **📌 Mini mode** — Compact always-on-top widget
- **🎨 Theme switcher** — Light mode, sunset mode, forest mode
- **📊 Audio visualizer** — Real-time waveform or spectrum display
- **💾 Favorites/History** — Remember recently loaded files
- **🌐 URL streaming** — Load audio from HTTP/HTTPS URLs
- **📱 Touch support** — Gesture-based controls for tablet use

---

## 📄 License

MIT License — feel free to use, modify, and distribute.
