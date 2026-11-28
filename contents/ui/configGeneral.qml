import QtQuick
import QtQuick.Controls as QQC
import QtQuick.Layouts as QQL
import QtQuick.Dialogs as QQD

import org.kde.kirigami as Kirigami

Kirigami.FormLayout {
    id: page

    property alias cfg_reset: reset.text

    property alias cfg_clearOnDraw: clearOnDraw.checked
    property alias cfg_clearOnRelease: clearOnRelease.checked

    Kirigami.Separator {
        Kirigami.FormData.isSection: true
        Kirigami.FormData.label: i18n("General")
    }

    QQL.RowLayout {
        QQC.TextField {
            id: reset

            placeholderText: i18n("test")
        }
    }

    QQC.CheckBox {
        id: clearOnDraw

        Kirigami.FormData.label: i18n("Clear on draw:")
    }
    QQC.CheckBox {
        id: clearOnRelease

        Kirigami.FormData.label: i18n("Clear on release:")
    }
}
