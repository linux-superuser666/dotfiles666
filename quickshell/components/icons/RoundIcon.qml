import QtQuick
import QtQuick.Layouts
import Quickshell
import qs.components.styles
import qs.components.texts

Rectangle {
    width: 19
    height: 20
    border.color: Colors.redx40
    radius: 100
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
