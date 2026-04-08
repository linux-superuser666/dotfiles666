import QtQuick
import QtQuick.Shapes
import qs.components.styles

Shape {
    id: root

    property int bracketWidth: 100
    property int bracketHeight: 50
    property color bracketColor: Colors.redx40
    property color strokeColor: Colors.redx70
    property real strokeWidth: 1

    width: root.bracketWidth
    height: root.bracketHeight

    ShapePath {
        strokeWidth: root.strokeWidth
        strokeColor: root.strokeColor
        fillColor: root.bracketColor
        startX: 0
        startY: height * 0.15

        PathLine {
            x: width * 0.15
            y: 0
        }

        PathLine {
            x: width * 0.85
            y: 0
        }

        PathLine {
            x: width
            y: height * 0.15
        }

        PathLine {
            x: width * 0.59
            y: height
        }

        PathLine {
            x: width * 0.41
            y: height
        }

        PathLine {
            x: 0
            y: height * 0.15
        }

    }

}
