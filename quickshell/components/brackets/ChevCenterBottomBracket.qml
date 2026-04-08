import QtQuick
import QtQuick.Shapes
import qs.components.styles

Rectangle {
    id: root

    property int btnWidth: 180
    property int btnHeight: 180
    property color btnBg: Colors.redx40
    property color btnBorder: Colors.redx70
    property real btnStroke: 1

    width: root.btnWidth
    height: root.btnHeight
    color: "transparent"

    Rectangle {
        width: root.btnWidth
        height: root.btnHeight
        color: "transparent"

        Shape {
            width: root.btnWidth
            height: root.btnHeight

            ShapePath {
                strokeWidth: root.btnStroke
                strokeColor: root.btnBorder
                fillColor: root.btnBg
                joinStyle: ShapePath.RoundJoin
                startX: width * 0.64
                startY: height * 0.83 // 1 - 0.17

                PathLine {
                    x: width * 0.67
                    y: height * 0.76 // 1 - 0.24
                }

                PathLine {
                    x: width * 0.53
                    y: height * 0.62 // 1 - 0.38
                }

                PathLine {
                    x: width * 0.47
                    y: height * 0.62
                }

                PathLine {
                    x: width * 0.33
                    y: height * 0.76
                }

                PathLine {
                    x: width * 0.36
                    y: height * 0.83
                }

                PathLine {
                    x: width * 0.64
                    y: height * 0.83
                }

            }

        }

    }

}
