import QtQuick
import QtQuick.Layouts
import Quickshell
import qs.components.styles
import qs.components.texts

Rectangle {
    id: root

    property color icoColor: Colors.darkbluex

    width: 19
    height: 19
    radius: 2
    border.color: root.icoColor
    color: "transparent"

    ColumnLayout {
        spacing: -2
        Layout.fillWidth: true
        Layout.fillHeight: true
        anchors.horizontalCenter: parent.horizontalCenter

        Rajdhani {
            text: "a 551"
            uppercase: true
            size: Texts.xxs
            color: root.icoColor
            fontWeight: "bold"
        }

        RowLayout {
            spacing: 1

            Rectangle {
                width: 8
                height: 8
                radius: height / 2
                color: root.icoColor
            }

            Rectangle {
                width: 8
                height: 8
                radius: height / 2
                color: root.icoColor
            }

        }

    }

}
