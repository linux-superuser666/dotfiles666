import QtQuick
import QtQuick.Shapes
import qs.components.styles

Shape {
    id: root

    property real shapeWidth: 173
    property real shapeHeight: 111
    property color fillStart: "#ff4d4d"
    property color fillEnd: "#990000"
    property color strokeColor: "#ffffff"
    property real strokeWidth: 1

    width: shapeWidth
    height: shapeHeight

    ShapePath {
        strokeWidth: root.strokeWidth
        strokeColor: root.strokeColor
        joinStyle: ShapePath.RoundJoin
        startX: width * 0
        startY: height * 0.58

        PathLine {
            x: width * 0.32
            y: height * 0
        }

        PathLine {
            x: width * 0.35
            y: height * 0
        }

        PathLine {
            x: width * 0.37
            y: height * 0.1
        }

        PathLine {
            x: width * 0.62
            y: height * 0.1
        }

        PathLine {
            x: width * 0.65
            y: height * 0
        }

        PathLine {
            x: width * 0.68
            y: height * 0
        }

        PathLine {
            x: width * 1
            y: height * 0.58
        }

        PathLine {
            x: width * 1
            y: height * 0.66
        }

        PathLine {
            x: width * 0.77
            y: height * 1
        }

        PathLine {
            x: width * 0.7
            y: height * 1
        }

        PathLine {
            x: width * 0.67
            y: height * 0.94
        }

        PathLine {
            x: width * 0.32
            y: height * 0.94
        }

        PathLine {
            x: width * 0.29
            y: height * 1
        }

        PathLine {
            x: width * 0.22
            y: height * 1
        }

        PathLine {
            x: width * 0
            y: height * 0.66
        }

        PathLine {
            x: width * 0
            y: height * 0.58
        }

        fillGradient: LinearGradient {
            x1: 0
            y1: 0
            x2: 0
            y2: root.height

            GradientStop {
                position: 0
                color: root.fillStart
            }

            GradientStop {
                position: 1
                color: root.fillEnd
            }

        }

    }

    ShapePath {
        strokeWidth: root.strokeWidth
        strokeColor: root.strokeColor
        fillColor: Colors.redx10
        joinStyle: ShapePath.RoundJoin
        startX: width * 0
        startY: height * 0.58

        PathLine {
            x: width * 0.32
            y: height * 0
        }

        PathLine {
            x: width * 0.35
            y: height * 0
        }

        PathLine {
            x: width * 0.37
            y: height * 0.1
        }

        PathLine {
            x: width * 0.62
            y: height * 0.1
        }

        PathLine {
            x: width * 0.65
            y: height * 0
        }

        PathLine {
            x: width * 0.68
            y: height * 0
        }

        PathLine {
            x: width * 1
            y: height * 0.58
        }

        PathLine {
            x: width * 1
            y: height * 0.66
        }

        PathLine {
            x: width * 0.77
            y: height * 1
        }

        PathLine {
            x: width * 0.7
            y: height * 1
        }

        PathLine {
            x: width * 0.67
            y: height * 0.94
        }

        PathLine {
            x: width * 0.32
            y: height * 0.94
        }

        PathLine {
            x: width * 0.29
            y: height * 1
        }

        PathLine {
            x: width * 0.22
            y: height * 1
        }

        PathLine {
            x: width * 0
            y: height * 0.66
        }

        PathLine {
            x: width * 0
            y: height * 0.58
        }

    }

}
