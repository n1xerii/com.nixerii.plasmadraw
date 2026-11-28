import QtQuick
import QtQuick.Controls as QQC
import QtQuick.Layouts as QQL
import QtQuick.Dialogs as QQD

import org.kde.kirigami as Kirigami

Kirigami.FormLayout {
    id: page

    property alias cfg_clearOnDraw: clearOnDraw.checked
    property alias cfg_clearOnRelease: clearOnRelease.checked

    property alias cfg_drawSize: drawSize.value
    property alias cfg_tipShape: tipShape.currentIndex
    property alias cfg_color: color.text

    Kirigami.Separator {
        Kirigami.FormData.isSection: true
        Kirigami.FormData.label: i18n("Drawing")
    }

    // drawing
    QQC.SpinBox {
        id: drawSize

        from: 1
        to: 99
        value: 5

        Kirigami.FormData.label: i18n("Size:")
    }
    QQC.TextField {
        id: color

        placeholderText: i18n("default: #ff3333")
        Kirigami.FormData.label: i18n("Color:")
    }
    QQC.ComboBox {
        id: tipShape

        model: ["round", "square"]

        Kirigami.FormData.label: i18n("Tip shape:")
    }

    // clearing
    QQC.CheckBox {
        id: clearOnDraw

        Kirigami.FormData.label: i18n("Clear on draw:")
    }
    QQC.CheckBox {
        id: clearOnRelease

        Kirigami.FormData.label: i18n("Clear on release:")
    }
}
