import QtQml
import QtQuick
import QtQuick.Layouts
import QtQuick.Window
import org.kde.plasma.components
import org.kde.plasma.plasmoid
import org.kde.plasma.core

PlasmoidItem {
    id: widget
    visible: true

    //Plasmoid.backgroundHints: Types.NoBackground

    Button {
        id: showOverlay
        enabled: true

        width: parent.width
        height: parent.height

        text: "OPEN"
        font.bold: true
        font.pointSize: 12

        onClicked: {
            overlay.visible = !overlay.visible;
        }
    }

    Window {
        id: overlay

        visible: false
        visibility: Window.FullScreen
        color: "transparent"

        flags: Qt.Window |
            Qt.FramelessWindowHint |
            Qt.WindowStaysOnTopHint

        // for drawing
        property bool drawingEnabled: true
        property var strokes: []
        property var currentStroke: []

        Canvas {
            id: canvas
            anchors.fill: parent

            onPaint: {
                const ctx = getContext("2d")
                ctx.clearRect(0, 0, width, height)

                ctx.lineWidth = 4
                ctx.lineCap = "round"
                ctx.lineJoin = "round"
                ctx.strokeStyle = "#ff3333"

                function drawStroke(points) {
                    if (points.length < 2) return

                    ctx.beginPath()
                    ctx.moveTo(points[0].x, points[0].y)

                    for (let i = 1; i < points.length; i++) {
                        ctx.lineTo(points[i].x, points[i].y)
                    }

                    ctx.stroke()
                }

                for (const stroke of overlay.strokes)
                    drawStroke(stroke)

                drawStroke(overlay.currentStroke)
            }

            MouseArea {
                anchors.fill: parent
                enabled: true//overlay.drawingEnabled

                onPressed: (mouse) => {
                    overlay.currentStroke = [
                        { x: mouse.x, y: mouse.y }
                    ]
                    canvas.requestPaint()
                }

                onPositionChanged: (mouse) => {
                    if (!pressed) return

                    overlay.currentStroke = overlay.currentStroke.concat([
                        { x: mouse.x, y: mouse.y }
                    ])

                    canvas.requestPaint()
                }

                onReleased: {
                    overlay.strokes = overlay.strokes.concat([
                        overlay.currentStroke
                    ])

                    overlay.currentStroke = []
                    canvas.requestPaint()
                }
            }

            TapHandler {
                acceptedButtons: Qt.RightButton
                onTapped: console.log("right clicked")
            }
        }

        Button {
            id: clearButton

            z: 2
            width: 200
            height: 120

            anchors {
                top: parent.top
                right: parent.right
                topMargin: 80
                rightMargin: 80
            }

            text: "CLEAR"
            font.bold: true
            font.pointSize: 20

            onClicked: {
                overlay.strokes = []
                overlay.currentStroke = []
                canvas.requestPaint()
            }
        }

        Shortcut {
            sequence: "Escape"
            onActivated: overlay.visible = false
        }
}
}
