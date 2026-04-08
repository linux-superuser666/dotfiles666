import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Basic
import QtQuick.Layouts
import Quickshell.Services.Pipewire
import qs.components.buttons
import qs.components.fills
import qs.components.icons
import qs.components.sliders
import qs.components.styles
import qs.components.texts
import qs.components.toggles

Rectangle {
    id: root

    required property PwNode node
    property int slideWidth: 300
    property int slideRute: 240
    property color knbColor: Colors.redx40
    property color brdColor: Colors.redx70
    property real value: 0

    implicitWidth: root.slideWidth
    implicitHeight: 22
    color: "transparent"
    Layout.alignment: Qt.AlignCenter

    SliderFrame {
        anchors.fill: parent
        bgColor: Colors.blackx
        borderColor: Colors.redx30
        borderWidth: 1
    }

    Rectangle {
        z: 1
        implicitWidth: root.slideWidth
        implicitHeight: 22
        color: "transparent"

        Rectangle {
            width: root.slideRute
            anchors.centerIn: parent
            height: 1
            color: Colors.redx30
        }

        RowLayout {
            anchors.fill: parent

            Rectangle {
                width: 25
                height: 14
                color: "transparent"

                Item {
                    anchors.centerIn: parent
                    width: 10
                    height: 9

                    Cevron {
                        anchors.fill: parent
                        direction: "left"
                    }

                }

                MouseArea {
                    cursorShape: Qt.PointingHandCursor
                    anchors.fill: parent
                    onClicked: console.log("down")
                }

            }

            FillX {
            }

            Rectangle {
                width: 25
                height: 14
                color: "transparent"

                Item {
                    width: 10
                    height: 9
                    anchors.centerIn: parent

                    Cevron {
                        anchors.fill: parent
                        direction: "right"
                    }

                }

                MouseArea {
                    cursorShape: Qt.PointingHandCursor
                    anchors.fill: parent
                    onClicked: console.log("up")
                }

            }

        }

    }

    Slider {
        id: control

        property bool dragging: false

        z: 2
        anchors.centerIn: parent
        Layout.preferredWidth: root.slideWidth
        value: 0
        onPressedChanged: {
            dragging = pressed;
        }

        onMoved: Binding {
            target: control
            property: "value"
            value: root.value
            when: !control.dragging
        }

        background: Rectangle {
            x: control.leftPadding
            y: control.topPadding + control.availableHeight / 2 - height / 2
            implicitWidth: root.slideRute
            implicitHeight: 22
            width: control.availableWidth
            height: implicitHeight
            color: "transparent"
        }

        handle: Rectangle {
            x: control.leftPadding + control.visualPosition * (control.availableWidth - width)
            y: control.topPadding + control.availableHeight / 2 - height / 2
            implicitWidth: 36
            implicitHeight: 18
            width: implicitWidth
            height: implicitHeight
            color: "transparent"

            SliderKnob {
                anchors.fill: parent
                bgColor: root.knbColor
                borderColor: root.brdColor
            }

            Text {
                anchors.centerIn: parent
                color: Colors.greyx
                font.weight: Font.Medium
                font.pixelSize: Texts.sm
                font.family: "Rajdhani"
                text: root.value
            }

        }

    }

}
