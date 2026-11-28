import QtQuick
import QtQuick.Controls as QQC
import QtQuick.Layouts as QQL
import QtQuick.Dialogs as QQD

import org.kde.kirigami as Kirigami

Kirigami.FormLayout {
    id: page

    property alias cfg_clearOnDraw: clearOnDraw.checked
    property alias cfg_clearOnRelease: clearOnRelease.checked

    property alias cfg_tipShape: tipShape.currentIndex

    Kirigami.Separator {
        Kirigami.FormData.isSection: true
        Kirigami.FormData.label: i18n("General")
    }

    QQC.CheckBox {
        id: clearOnDraw

        Kirigami.FormData.label: i18n("Clear on draw:")
    }
    QQC.CheckBox {
        id: clearOnRelease

        Kirigami.FormData.label: i18n("Clear on release:")
    }

    QQC.ComboBox {
        id: tipShape

        model: ["round", "square"]

        Kirigami.FormData.label: i18n("Tip shape:")
    }
}
