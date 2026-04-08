import QtQuick
import QtQuick.Shapes
import qs.components.styles

Shape {
    id: root

    property int boxWidth: 255
    property int boxHeight: 70
    property color bgColor: Colors.redx10
    property color borderColor: Colors.redx80
    property real borderWidth: 1

    width: boxWidth
    height: boxHeight

    ShapePath {
        strokeWidth: root.borderWidth
        strokeColor: root.borderColor
        fillColor: root.bgColor
        startX: 0
        startY: 0

        PathLine {
            x: root.width
            y: 0
        }

        PathLine {
            x: root.width
            y: root.height * 0.88
        }

        PathLine {
            x: root.width * 0.96
            y: root.height
        }

        PathLine {
            x: 0
            y: root.height
        }

        PathLine {
            x: 0
            y: 0
        }

    }

}
