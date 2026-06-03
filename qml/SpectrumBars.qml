import QtQuick
import RainSounds

Item {
    id: root

    implicitHeight: 60
    implicitWidth: parent ? parent.width : 300

    property color barColor: Theme.accentPrimary
    property color barGlow: Theme.accentRain

    Canvas {
        id: visualizerCanvas
        anchors.fill: parent

        onPaint: {
            var ctx = getContext("2d")
            ctx.reset()

            var barData = AudioVisualizer.bars
            var count = barData.length
            if (count === 0) return

            var barWidth = (width - (count - 1) * 2) / count
            var maxHeight = height

            for (var i = 0; i < count; i++) {
                var value = barData[i]
                var barHeight = Math.max(2, value * maxHeight)
                var x = i * (barWidth + 2)
                var y = maxHeight - barHeight

                // Gradient from accentPrimary at bottom to accentRain at top
                var grad = ctx.createLinearGradient(x, maxHeight, x, y)
                grad.addColorStop(0.0, root.barColor)
                grad.addColorStop(1.0, root.barGlow)

                ctx.fillStyle = grad
                ctx.globalAlpha = 0.7 + value * 0.3

                // Rounded bar
                var r = Math.min(barWidth / 2, 3)
                ctx.beginPath()
                ctx.moveTo(x + r, y)
                ctx.lineTo(x + barWidth - r, y)
                ctx.quadraticCurveTo(x + barWidth, y, x + barWidth, y + r)
                ctx.lineTo(x + barWidth, maxHeight)
                ctx.lineTo(x, maxHeight)
                ctx.lineTo(x, y + r)
                ctx.quadraticCurveTo(x, y, x + r, y)
                ctx.closePath()
                ctx.fill()
            }

            ctx.globalAlpha = 1.0
        }

        Connections {
            target: AudioVisualizer
            function onBarsChanged() {
                visualizerCanvas.requestPaint()
            }
        }
    }

    // Fade in/out
    opacity: AudioVisualizer.isActive ? 1.0 : 0.0
    Behavior on opacity {
        NumberAnimation { duration: Theme.animToggle }
    }
}
