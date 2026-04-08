import QtQuick
import QtQuick.Shapes
import qs.components.styles

Shape {
    id: root

    property int barWidth: 5
    property int barHeight: 20
    property color barColor: Colors.redx

    width: barWidth
    height: barHeight

    ShapePath {
        id: shapePath

        strokeWidth: 0
        fillColor: root.barColor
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
            y: height * 0.85
        }

        PathLine {
            x: width * 0.5
            y: height
        }

        PathLine {
            x: 0
            y: height
        }

        PathLine {
            x: 0
            y: height * 0.85
        }

        PathLine {
            x: width * 0.05
            y: height * 0.85
        }

        PathLine {
            x: width * 0.05
            y: height * 0.57
        }

        PathLine {
            x: 0
            y: height * 0.57
        }

        PathLine {
            x: 0
            y: 0
        }

    }

}
