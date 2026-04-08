import QtQuick
import QtQuick.Layouts
import Quickshell
import qs.components.styles
import qs.components.texts

Rectangle {
    id: root

    property int iconWidth: 19
    property int iconHeight: 20

    width: root.iconWidth
    height: root.iconHeight
    border.color: Colors.redx40
    border.width: 1
    radius: 2
    color: "transparent"

    ColumnLayout {
        spacing: 1
        Layout.fillWidth: true
        Layout.fillHeight: true
        anchors.verticalCenter: parent.verticalCenter
        anchors.horizontalCenter: parent.horizontalCenter

        RowLayout {
            spacing: 1

            Repeater {
                model: 3

                Rectangle {
                    width: 3
                    height: 3
                    border.color: Colors.redx40
                    radius: 100
                    color: "transparent"
                }

            }

        }

        RowLayout {
            spacing: 1

            Repeater {
                model: 3

                Rectangle {
                    width: 3
                    height: 3
                    border.color: Colors.redx40
                    radius: 100
                    color: "transparent"
                }

            }

        }

        RowLayout {
            spacing: 1

            Repeater {
                model: 3

                Rectangle {
                    width: 3
                    height: 3
                    color: Colors.redx40
                }

            }

        }

    }

}
