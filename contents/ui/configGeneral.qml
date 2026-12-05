import QtQuick
import QtQuick.Controls as QQC
import QtQuick.Layouts as QQL
import QtQuick.Dialogs as QQD

import org.kde.kirigami as Kirigami

Kirigami.FormLayout {
    id: page

    // brush
    property alias cfg_brushSize: brushSize.value
    property alias cfg_brushShape: brushShape.currentIndex
    property alias cfg_brushColor: brushColor.text

    property alias cfg_canvasOpacity: canvasOpacity.value

    // overlay & canvas
    property alias cfg_overlayTransparent: overlayTransparent.checked
    property alias cfg_overlayColor: overlayColor.currentIndex
    property alias cfg_clearOnDraw: clearOnDraw.checked
    property alias cfg_clearOnRelease: clearOnRelease.checked

    // launcher
    property alias cfg_openText: openText.text


    Kirigami.Separator {
        Kirigami.FormData.isSection: true
        Kirigami.FormData.label: i18n("Brush")
    }

    QQC.SpinBox {
        id: brushSize

        value: 5
        from: 1
        to: 99

        Kirigami.FormData.label: i18n("Size:")
    }
    QQC.TextField {
        id: brushColor

        placeholderText: i18n("default: #ff3333")
        Kirigami.FormData.label: i18n("Color:")
    }
    QQC.ComboBox {
        id: brushShape

        model: ["round", "square"]

        Kirigami.FormData.label: i18n("Shape:")
    }
    QQL.RowLayout {
        Kirigami.FormData.label: i18n("Brush opacity:")
        QQC.Slider {
            id: canvasOpacity

            value: 1.0
            from: 0.0
            to: 1.0
            stepSize: 0.05
        }
        QQC.Label {
            id: opacityLabel

            text: canvasOpacity.value
        }
    }


    Kirigami.Separator {
        Kirigami.FormData.isSection: true
        Kirigami.FormData.label: i18n("Canvas")
    }

    QQC.CheckBox {
        id: overlayTransparent

        Kirigami.FormData.label: i18n("Draw over screen:")
    }
    QQC.ComboBox {
        id: overlayColor

        model: ["Grey", "White", "Black"]

        Kirigami.FormData.label: i18n("Canvas color:")
    }
    QQC.CheckBox {
        id: clearOnDraw

        Kirigami.FormData.label: i18n("Clear on draw:")
    }
    QQC.CheckBox {
        id: clearOnRelease

        Kirigami.FormData.label: i18n("Clear on release:")
    }


    Kirigami.Separator {
        Kirigami.FormData.isSection: true
        Kirigami.FormData.label: i18n("Launcher")
    }

    QQL.RowLayout {
        Kirigami.FormData.label: i18n("Launcher Button:")
        QQC.TextField {
            id: openText

            placeholderText: i18n("default: 🖌️")
        }
    }
}
