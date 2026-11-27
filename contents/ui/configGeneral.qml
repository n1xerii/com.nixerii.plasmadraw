import QtQuick
import QtQuick.Controls as QQC
import QtQuick.Layouts as QQL
import QtQuick.Dialogs as QQD

import org.kde.kirigami as Kirigami

Kirigami.FormLayout {
    id: page

    property alias cfg_reset: reset.text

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
}
