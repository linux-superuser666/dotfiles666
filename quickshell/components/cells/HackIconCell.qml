import QtQuick
import QtQuick.Shapes
import qs.components.styles

Shape {
    id: root

    property int boxWidth: 32
    property int boxHeight: 30
    property color bgColor: Colors.blackx70
    property color borderColor: Colors.greyx30
    property real borderWidth: 1

    width: boxWidth
    height: boxHeight

    ShapePath {
        strokeWidth: 0
        fillColor: root.bgColor
        startX: width * 0
        startY: height * 0

        PathLine {
            x: width * 0.85
            y: height * 0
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
            x: width * 0.78
            y: height * 1
        }

        PathLine {
            x: width * 0.73
            y: height * 0.92
        }

        PathLine {
            x: width * 0.27
            y: height * 0.92
        }

        PathLine {
            x: width * 0.2
            y: height * 1
        }

        PathLine {
            x: width * 0
            y: height * 1
        }

        PathLine {
            x: width * 0
            y: height * 0
        }

    }

    ShapePath {
        strokeWidth: root.borderWidth
        strokeColor: root.borderColor
        fillColor: "transparent"
        joinStyle: ShapePath.RoundJoin
        capStyle: ShapePath.RoundCap
        startX: width * 0
        startY: height * 0

        PathLine {
            x: width * 0.85
            y: height * 0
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
            x: width * 0.78
            y: height * 1
        }

        PathLine {
            x: width * 0.73
            y: height * 0.92
        }

        PathLine {
            x: width * 0.27
            y: height * 0.92
        }

        PathLine {
            x: width * 0.2
            y: height * 1
        }

        PathLine {
            x: width * 0
            y: height * 1
        }

        PathLine {
            x: width * 0
            y: height * 0
        }

    }

}
