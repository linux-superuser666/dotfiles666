import Qt5Compat.GraphicalEffects
import QtQuick
import QtQuick.Shapes
import qs.components.styles

Item {
    id: root

    property int boxWidth: 263
    property int boxHeight: 40
    property color bgColor: Colors.blackx70
    property color borderColor: Colors.greyx30
    property real borderWidth: 1
    // shadow properties (biar reusable)
    property color shadowColor: "#80000000"
    property real shadowRadius: 8
    property real shadowSamples: 17
    property real shadowVerticalOffset: 2

    width: boxWidth
    height: boxHeight

    Shape {
        id: shape

        anchors.fill: parent

        ShapePath {
            strokeWidth: 0
            fillColor: root.bgColor
            startX: 0
            startY: 0

            PathLine {
                x: width * 0.97
                y: 0
            }

            PathLine {
                x: width
                y: height * 0.18
            }

            PathLine {
                x: width
                y: height
            }

            PathLine {
                x: width * 0.013
                y: height
            }

            PathLine {
                x: width * 0.013
                y: height * 0.62
            }

            PathLine {
                x: 0
                y: height * 0.55
            }

            PathLine {
                x: 0
                y: 0
            }

        }

        ShapePath {
            strokeWidth: root.borderWidth
            strokeColor: root.borderColor
            fillColor: "transparent"
            joinStyle: ShapePath.RoundJoin
            capStyle: ShapePath.RoundCap
            startX: 0
            startY: 0

            PathLine {
                x: width * 0.97
                y: 0
            }

            PathLine {
                x: width
                y: height * 0.18
            }

            PathLine {
                x: width
                y: height
            }

            PathLine {
                x: width * 0.013
                y: height
            }

            PathLine {
                x: width * 0.013
                y: height * 0.62
            }

            PathLine {
                x: 0
                y: height * 0.55
            }

            PathLine {
                x: 0
                y: 0
            }

        }

    }

    DropShadow {
        anchors.fill: shape
        source: shape
        radius: root.shadowRadius
        samples: root.shadowSamples
        color: root.shadowColor
        verticalOffset: 0
        horizontalOffset: 0
        transparentBorder: true
    }

}
