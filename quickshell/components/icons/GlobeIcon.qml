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

    Rectangle {
        width: 19
        height: 20
        border.color: Colors.redx40
        radius: 100
        color: "transparent"

        RowLayout {
            spacing: 2
            Layout.fillWidth: true
            Layout.fillHeight: true
            anchors.fill: parent

            Rectangle {
                height: 13
                Layout.alignment: Qt.AlignCenter
                width: 1
                color: "transparent"
            }

            Rectangle {
                Layout.alignment: Qt.AlignCenter
                height: 16
                width: 1
                color: Colors.redx40
            }

            Rectangle {
                height: 18
                Layout.alignment: Qt.AlignCenter
                width: 1
                color: Colors.redx40
            }

            Rectangle {
                height: 16
                Layout.alignment: Qt.AlignCenter
                width: 1
                color: Colors.redx40
            }

            Rectangle {
                height: 13
                Layout.alignment: Qt.AlignCenter
                width: 1
                color: "transparent"
            }

        }

    }

    ColumnLayout {
        spacing: 2
        Layout.fillWidth: true
        Layout.fillHeight: true
        anchors.fill: parent

        Rectangle {
            height: 1
            width: 13
            Layout.alignment: Qt.AlignCenter
            color: "transparent"
        }

        Rectangle {
            height: 1
            width: 14
            Layout.alignment: Qt.AlignCenter
            color: Colors.redx40
        }

        Rectangle {
            height: 1
            width: 19
            Layout.alignment: Qt.AlignCenter
            color: Colors.redx40
        }

        Rectangle {
            height: 1
            width: 14
            Layout.alignment: Qt.AlignCenter
            color: Colors.redx40
        }

        Rectangle {
            Layout.alignment: Qt.AlignCenter
            height: 1
            width: 13
            color: "transparent"
        }

    }

}
