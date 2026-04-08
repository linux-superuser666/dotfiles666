import QtQuick
import QtQuick.Shapes
import qs.components.styles

Shape {
    id: root

    property int boxWidth: 75
    property int boxHeight: 68
    property color bgColor: Colors.darkbluex
    property color borderColor: Colors.redx80
    property real borderWidth: 1

    width: boxWidth
    height: boxHeight

    ShapePath {
        strokeWidth: 0
        fillColor: root.bgColor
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
            x: width * 0.69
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

    // ===== BORDER =====
    ShapePath {
        strokeWidth: root.borderWidth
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
            x: width * 0.69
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
