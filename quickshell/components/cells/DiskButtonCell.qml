import QtQuick
import QtQuick.Layouts
import QtQuick.Shapes
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
import qs.components.styles

Shape {
    id: root

    property real fillPercent: 0
    property color bgColor: "transparent"
    property color borderColor: Colors.redx40
    property real borderWidth: 1
    property int cellWidth: 35
    property int cellHeight: 35
    property color fillGrad: Colors.redx30

    width: root.cellWidth
    height: root.cellHeight

    ShapePath {
        strokeWidth: 0
        startX: width * 0
        startY: height * 0

        PathLine {
            x: width * 0.24
            y: height * 0
        }

        PathLine {
            x: width * 0.29
            y: height * 0.05
        }

        PathLine {
            x: width * 0.71
            y: height * 0.05
        }

        PathLine {
            x: width * 0.76
            y: height * 0
        }

        PathLine {
            x: width * 1
            y: height * 0
        }

        PathLine {
            x: width * 1
            y: height * 0.56
        }

        PathLine {
            x: width * 0.93
            y: height * 0.65
        }

        PathLine {
            x: width * 0.93
            y: height * 0.93
        }

        PathLine {
            x: width * 0.89
            y: height * 1
        }

        PathLine {
            x: width * 0.1
            y: height * 1
        }

        PathLine {
            x: width * 0
            y: height * 0.9
        }

        PathLine {
            x: width * 0
            y: height * 0
        }

        fillGradient: LinearGradient {
            x1: 0
            y1: root.height
            x2: 0
            y2: root.height * (1 - root.fillPercent)

            GradientStop {
                position: 0
                color: root.fillGrad
            }

            GradientStop {
                position: 1
                color: "transparent"
            }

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
            x: width * 0.24
            y: height * 0
        }

        PathLine {
            x: width * 0.29
            y: height * 0.05
        }

        PathLine {
            x: width * 0.71
            y: height * 0.05
        }

        PathLine {
            x: width * 0.76
            y: height * 0
        }

        PathLine {
            x: width * 1
            y: height * 0
        }

        PathLine {
            x: width * 1
            y: height * 0.56
        }

        PathLine {
            x: width * 0.93
            y: height * 0.65
        }

        PathLine {
            x: width * 0.93
            y: height * 0.93
        }

        PathLine {
            x: width * 0.89
            y: height * 1
        }

        PathLine {
            x: width * 0.1
            y: height * 1
        }

        PathLine {
            x: width * 0
            y: height * 0.9
        }

        PathLine {
            x: width * 0
            y: height * 0
        }

    }

    Behavior on fillPercent {
        NumberAnimation {
            duration: 800
            easing.type: Easing.InOutQuad
        }

    }

}
