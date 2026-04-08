import QtQuick
import QtQuick.Shapes

Shape {
    id: root

    property color bgColor: "transparent"
    property color borderColor: "red"
    property real borderWidth: 1
    property int cellWidth: 35
    property int cellHeight: 35

    width: cellWidth
    height: cellHeight

    ShapePath {
        id: shapePath

        strokeWidth: root.borderWidth
        strokeColor: root.borderColor
        fillColor: root.bgColor
        joinStyle: ShapePath.RoundJoin
        capStyle: ShapePath.RoundCap
        startX: root.width * 0
        startY: root.height * 0

        PathLine {
            x: root.width * 0.22
            y: root.height * 0
        }

        PathLine {
            x: root.width * 0.3
            y: root.height * 0.05
        }

        PathLine {
            x: root.width * 0.73
            y: root.height * 0.05
        }

        PathLine {
            x: root.width * 0.81
            y: root.height * 0
        }

        PathLine {
            x: root.width * 1
            y: root.height * 0
        }

        PathLine {
            x: root.width * 1
            y: root.height * 0.56
        }

        PathLine {
            x: root.width * 0.93
            y: root.height * 0.65
        }

        PathLine {
            x: root.width * 0.93
            y: root.height * 0.93
        }

        PathLine {
            x: root.width * 0.89
            y: root.height * 1
        }

        PathLine {
            x: root.width * 0.1
            y: root.height * 1
        }

        PathLine {
            x: root.width * 0
            y: root.height * 0.9
        }

        PathLine {
            x: root.width * 0
            y: root.height * 0
        }

    }

}
