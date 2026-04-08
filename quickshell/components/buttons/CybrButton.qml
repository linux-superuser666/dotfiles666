import QtQuick
import QtQuick.Controls
import QtQuick.Shapes
import qs.components.animations
import qs.components.borders
import qs.components.brackets
import qs.components.buttons
import qs.components.cells
import qs.components.fills
import qs.components.presets
import qs.components.sliders
import qs.components.styles
import qs.components.texts
import qs.components.toggles

Rectangle {
    id: root

    property alias text: label.text
    property color btnColor: Colors.blackx80
    property color borderColor: Colors.redx40
    property color textColor: Colors.redx
    property int btnWidth: 100
    property int btnHeight: 20

    signal clicked()

    width: root.btnWidth
    height: root.btnHeight
    // color: mouseArea.pressed ? Qt.darker(btnColor, 1.3) : btnColor
    color: "transparent"

    Shape {
        width: root.btnWidth
        height: root.btnHeight

        ShapePath {
            strokeWidth: 0
            fillColor: root.btnColor
            startX: 0
            startY: 0

            PathLine {
                x: width
                y: 0
            }

            PathLine {
                x: width
                y: height * 0.7
            }

            PathLine {
                x: width * 0.95
                y: height
            }

            PathLine {
                x: 0
                y: height
            }

            PathLine {
                x: 0
                y: 0
            }

        }

        ShapePath {
            strokeWidth: 1
            strokeColor: root.borderColor
            fillColor: "transparent"
            joinStyle: ShapePath.RoundJoin
            capStyle: ShapePath.RoundCap
            startX: 0
            startY: 0

            PathLine {
                x: width
                y: 0
            }

            PathLine {
                x: width
                y: height * 0.7
            }

            PathLine {
                x: width * 0.95
                y: height
            }

            PathLine {
                x: 0
                y: height
            }

            PathLine {
                x: 0
                y: 0
            }

        }

    }

    Row {
        anchors.centerIn: parent

        Rajdhani {
            id: label

            text: "Button"
            color: textColor
            size: Texts.xs
            uppercase: true
        }

    }

    MouseArea {
        id: mouseArea

        anchors.fill: parent
        hoverEnabled: true
        onEntered: root.opacity = 0.85
        onExited: root.opacity = 1
        onClicked: root.clicked()
    }

}
