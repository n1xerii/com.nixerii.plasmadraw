import QtQml
import QtQuick
import QtQuick.Layouts
import QtQuick.Window
import QtQuick.Dialogs
import org.kde.plasma.components
import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore

PlasmoidItem {
    id: widget
    visible: true

    //Plasmoid.backgroundHints: PlasmaCore.Types.NoBackground

    property bool overlayActive: false;

    property bool clearOnDraw: plasmoid.configuration.clearOnDraw;
    property bool clearOnRelease: plasmoid.configuration.clearOnRelease;

    Button {
        id: showOverlay

        width: parent.width
        height: parent.height

        anchors.fill: parent

        contentItem: Text {
            text: plasmoid.configuration.openText
            font.bold: true
            font.pixelSize: parent.height * 0.4
            color: "white"

            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter

            anchors.fill: parent
        }

        onClicked: {
            overlayActive = !overlayActive;
        }
    }

    Window {
        id: overlay
        
        visibility: overlayActive ? Window.FullScreen : Window.Hidden

        flags: Qt.Window |
            Qt.FramelessWindowHint |
            Qt.WindowStaysOnTopHint

        property bool drawingEnabled: true
        property var strokes: []
        property var currentStroke: []

        property int expectedSize: plasmoid.configuration.brushSize
        property string expectedColor: plasmoid.configuration.brushColor
        property string expectedShape: getBrushShape()
        property double expectedOpacity: plasmoid.configuration.canvasOpacity

        property string expectedJoin: getJoin()

        color: plasmoid.configuration.overlayTransparent ? "transparent" : getCanvasColor()

        function getBrushShape() {
            switch (plasmoid.configuration.brushShape) {
                case 0:
                    return "round"
                    break;
                case 1:
                    return "square"
                    break;
                default:
                    return "round"
                    break;
            }
        }

        function getJoin() {
            switch (overlay.expectedShape) {
                case "round":
                    return "round"
                    break;
                case "square":
                    return "bevel"
                    break;
                default:
                    return "round"
                    break;
            }
        }

        function getCanvasColor() {
            switch (plasmoid.configuration.overlayColor) {
                case 0:
                    return "grey"
                    break;
                case 1:
                    return "white"
                    break;
                case 2:
                    return "black"
                    break;
                default:
                    return "grey"
                    break;
            }
        }

        Canvas {
            id: canvas
            anchors.fill: parent
            opacity: overlay.expectedOpacity

            function clearDrawings() {
                overlay.strokes = []
                overlay.currentStroke = []
                canvas.requestPaint()
            }

            onPaint: {
                const ctx = getContext("2d")
                ctx.clearRect(0, 0, width, height)

                ctx.lineWidth = overlay.expectedSize
                ctx.lineCap = overlay.expectedShape
                ctx.lineJoin = overlay.expectedJoin
                ctx.strokeStyle = overlay.expectedColor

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
                        canvas.clearDrawings();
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

        Rectangle {
            id: toolboxBackgroundFill

            z: 1
            width: 250
            height: 80

            color: "black"
            radius: 12
            border.color: "white"
            border.width: 5

            anchors {
                top: parent.top
                right: parent.right
                topMargin: 50
                rightMargin: 150
            }

            RowLayout {
                id: toolboxLayout

                z: 2
                spacing: 8

                anchors {
                    top: parent.top
                    right: parent.right
                }

                width: parent.width
                height: parent.height

                Button {
                    id: colorPick
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    z: 3

                    contentItem: Text {
                        text: "🎨"
                        font.bold: true
                        font.pixelSize: parent.height * 0.60

                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter

                        anchors.fill: parent
                    }

                    onClicked: colorPicker.open()
                }
                ColorDialog {
                    id: colorPicker

                    onAccepted: {
                        plasmoid.configuration.brushColor = selectedColor;
                    }
                }

                SpinBox {
                    id: brushSize
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    z: 3

                    value: 5
                    from: 1
                    to: 99

                    onValueModified: {
                        plasmoid.configuration.brushSize = value;
                    }
                }
                Button {
                    id: clearButton
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    z: 3

                    contentItem: Text {
                        text: "🗑️"
                        font.bold: true
                        font.pixelSize: parent.height * 0.60

                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter

                        anchors.fill: parent
                    }

                    onClicked: { 
                        canvas.clearDrawings(); 
                    }
                }
            }
        }

        Shortcut {
            sequence: "Escape"
            onActivated: overlayActive = false;
        }
    }
}
