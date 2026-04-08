import QtQuick
import QtQuick.Layouts
import QtQuick.Shapes
import Quickshell
import Quickshell.Services.UPower
import qs.components.styles

Rectangle {
    id: root

    property int xSize: 26
    property int ySize: 45
    property int battX: 23
    property int battFull: 16
    property color fills: Colors.redx40
    property color storkes: Colors.redx80
    property color fillBatt: Colors.redx70
    property int percentage: Math.round(UPower.displayDevice.percentage * 100)
    property bool charging: UPower.displayDevice.state === UPowerDeviceState.Charging
    property bool onBattery: !charging

    width: root.xSize
    height: root.ySize
    color: "transparent"

    ColumnLayout {
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 2
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: 1
        visible: root.onBattery

        Rectangle {
            Layout.alignment: Qt.AlignBottom | Qt.AlignHCenter
            width: root.battFull
            height: 4
            color: root.fillBatt
            visible: root.percentage >= 100
        }

        Rectangle {
            Layout.alignment: Qt.AlignBottom | Qt.AlignHCenter
            width: root.battFull
            height: 2
            color: root.fillBatt
            visible: root.percentage >= 90
        }

        Rectangle {
            Layout.alignment: Qt.AlignBottom | Qt.AlignHCenter
            width: root.battX
            height: 4
            color: root.fillBatt
            visible: root.percentage >= 80
        }

        Rectangle {
            Layout.alignment: Qt.AlignBottom | Qt.AlignHCenter
            width: root.battX
            height: 2
            color: root.fillBatt
            visible: root.percentage >= 70
        }

        Rectangle {
            Layout.alignment: Qt.AlignBottom | Qt.AlignHCenter
            width: root.battX
            height: 4
            color: root.fillBatt
            visible: root.percentage >= 60
        }

        Rectangle {
            Layout.alignment: Qt.AlignBottom | Qt.AlignHCenter
            width: root.battX
            height: 5
            color: root.fillBatt
            visible: root.percentage >= 50
        }

        Rectangle {
            Layout.alignment: Qt.AlignBottom | Qt.AlignHCenter
            width: root.battX
            height: 4
            color: root.fillBatt
            visible: root.percentage >= 40
        }

        Rectangle {
            Layout.alignment: Qt.AlignBottom | Qt.AlignHCenter
            width: root.battX
            height: 2
            color: root.fillBatt
            visible: root.percentage >= 30
        }

        Rectangle {
            Layout.alignment: Qt.AlignBottom | Qt.AlignHCenter
            width: root.battX
            height: 4
            color: root.fillBatt
            visible: root.percentage >= 20
        }

        Rectangle {
            Layout.alignment: Qt.AlignBottom | Qt.AlignHCenter
            width: root.battX
            height: 2
            color: root.fillBatt
            visible: root.percentage >= 10
        }

    }

    Shape {
        width: root.xSize
        height: root.ySize
        visible: root.onBattery

        ShapePath {
            strokeWidth: 1
            strokeColor: root.storkes
            fillColor: root.fills
            startX: width * 0
            startY: height * 0.15

            PathLine {
                x: width * 0.15
                y: height * 0.15
            }

            PathLine {
                x: width * 0.15
                y: height * 0
            }

            PathLine {
                x: width * 0.85
                y: height * 0
            }

            PathLine {
                x: width * 0.85
                y: height * 0.15
            }

            PathLine {
                x: width * 1
                y: height * 0.15
            }

            PathLine {
                x: width * 1
                y: height * 1
            }

            PathLine {
                x: width * 0
                y: height * 1
            }

            PathLine {
                x: width * 0
                y: height * 0.15
            }

        }

    }

    Shape {
        width: 30
        height: 45
        visible: root.charging

        ShapePath {
            strokeWidth: 1
            strokeColor: root.storkes
            fillColor: root.fills
            startX: width * 0.7
            startY: height * 0

            PathLine {
                x: width * 0.41
                y: height * 0.44
            }

            PathLine {
                x: width * 1
                y: height * 0.39
            }

            PathLine {
                x: width * 0.3
                y: height * 1
            }

            PathLine {
                x: width * 0.59
                y: height * 0.56
            }

            PathLine {
                x: width * 0
                y: height * 0.61
            }

            PathLine {
                x: width * 0.7
                y: height * 0
            }

        }

        SequentialAnimation on opacity {
            running: root.charging
            loops: Animation.Infinite

            NumberAnimation {
                from: 1
                to: 0.2
                duration: 900
                easing.type: Easing.InOutQuad
            }

            NumberAnimation {
                from: 0.2
                to: 1
                duration: 900
                easing.type: Easing.InOutQuad
            }

        }

    }

}
