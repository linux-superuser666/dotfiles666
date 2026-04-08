import QtQuick
import QtQuick.Layouts
import QtQuick.Shapes
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
import qs.components.styles

Rectangle {
    id: root

    property color bgColor: "transparent"
    property color borderColor: Colors.redx40
    property color bracketColor: Colors.redx40
    property real borderWidth: 1
    property real closeBracket: 1
    property real openBracket: 2

    width: 40
    height: 40
    color: "transparent"

    ColumnLayout {
        spacing: root.closeBracket

        Rectangle {
            width: 23
            radius: 2
            Layout.alignment: Qt.AlignHCenter
            height: 2
            color: root.bracketColor
        }

        Shape {
            width: 40
            height: 40

            ShapePath {
                strokeWidth: 0
                fillColor: root.bgColor
                startX: width * 0
                startY: height * 0

                PathLine {
                    x: width * 0.22
                    y: height * 0
                }

                PathLine {
                    x: width * 0.3
                    y: height * 0.05
                }

                PathLine {
                    x: width * 0.73
                    y: height * 0.05
                }

                PathLine {
                    x: width * 0.81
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

            // ===== BORDER (IDENTIK, WAJIB) =====
            ShapePath {
                strokeWidth: root.borderWidth
                strokeColor: root.borderColor
                fillColor: "transparent"
                joinStyle: ShapePath.RoundJoin
                capStyle: ShapePath.RoundCap
                startX: width * 0
                startY: height * 0

                PathLine {
                    x: width * 0.22
                    y: height * 0
                }

                PathLine {
                    x: width * 0.3
                    y: height * 0.05
                }

                PathLine {
                    x: width * 0.73
                    y: height * 0.05
                }

                PathLine {
                    x: width * 0.81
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

        }

    }

}
