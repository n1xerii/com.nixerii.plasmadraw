import QtQml
import QtQuick
import QtQuick.Layouts
import QtQuick.Window
import org.kde.plasma.components
import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore

PlasmoidItem {
    id: widget
    visible: true

    Plasmoid.backgroundHints: PlasmaCore.Types.NoBackground

    property bool overlayActive: false;

    property bool clearOnDraw: plasmoid.configuration.clearOnDraw;
    property bool clearOnRelease: plasmoid.configuration.clearOnRelease;

    Button {
        id: showOverlay

        width: parent.width
        height: parent.height

        text: "OPEN"
        font.bold: true
        font.pointSize: 12

        onClicked: {
            // make overlay visible
            //overlay.visible = !overlay.visible;

            overlayActive = !overlayActive;

            // enable mouse
            //mouseDraw.enabled = !mouseDraw.enabled;
        }
    }

    Window {
        id: overlay

        // visible when open is clicked
        //visible: false
        
        visibility: overlayActive ? Window.FullScreen : Window.Hidden // overlay.visible ? Window.FullScreen : false
        color: "transparent"
        opacity: 0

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

                ctx.lineWidth = 3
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
                id: mouseDraw
                anchors.fill: parent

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
                    if (clearOnRelease) {
                        clearDrawings();
                        return;
                    }
                    if (clearOnDraw) return;

                    overlay.strokes = overlay.strokes.concat([
                        overlay.currentStroke
                    ])

                    overlay.currentStroke = []
                    canvas.requestPaint()
                }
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
                clearDrawings();
            }
        }

        Shortcut {
            sequence: "Escape"
            onActivated: overlayActive = false;
        }
    }


    function clearDrawings() {
        overlay.strokes = []
        overlay.currentStroke = []
        canvas.requestPaint()
    }
}
