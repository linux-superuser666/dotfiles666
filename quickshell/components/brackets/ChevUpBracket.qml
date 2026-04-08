import QtQuick
import QtQuick.Shapes

Shape {
    id: root

    property real shapeWidth: 45
    property real shapeHeight: 9
    property color fillColor: "transparent"
    property color strokeColor: "#ffffff"
    property real strokeWidth: 1

    width: shapeWidth
    height: shapeHeight

    ShapePath {
        strokeWidth: root.strokeWidth
        strokeColor: root.strokeColor
        fillColor: root.fillColor
        joinStyle: ShapePath.RoundJoin
        startX: width * 0.05
        startY: height * (1 - 0.15)

        PathLine {
            x: width * 0.1
            y: height * (1 - 0)
        }

        PathLine {
            x: width * 0.89
            y: height * (1 - 0)
        }

        PathLine {
            x: width * 0.9
            y: height * (1 - 0.14)
        }

        PathLine {
            x: width * 1
            y: height * (1 - 1)
        }

        PathLine {
            x: width * 0.73
            y: height * (1 - 1)
        }

        PathLine {
            x: width * 0.67
            y: height * (1 - 0.78)
        }

        PathLine {
            x: width * 0.39
            y: height * (1 - 0.78)
        }

        PathLine {
            x: width * 0.35
            y: height * (1 - 1)
        }

        PathLine {
            x: width * 0
            y: height * (1 - 1)
        }

        PathLine {
            x: width * 0.05
            y: height * (1 - 0.15)
        }

    }

}
