import QtQuick
import QtQuick.Shapes
import qs.components.styles

Rectangle {
    id: root

    property int btnWidth: 180
    property int btnHeight: 180
    property color btnBorder: Colors.redx70
    property real btnStroke: 1
    property color fillStart: Colors.redx40
    property color fillEnd: Colors.redx40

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
                joinStyle: ShapePath.RoundJoin
                startX: width * 0
                startY: height * 0.49

                PathLine {
                    x: width * 0
                    y: height * 0.54
                }

                PathLine {
                    x: width * 0.42
                    y: height * 1
                }

                PathLine {
                    x: width * 0.45
                    y: height * 1
                }

                PathLine {
                    x: width * 0.31
                    y: height * 0.84
                }

                PathLine {
                    x: width * 0.31
                    y: height * 0.78
                }

                PathLine {
                    x: width * 0.47
                    y: height * 0.6
                }

                PathLine {
                    x: width * 0.47
                    y: height * 0.4
                }

                PathLine {
                    x: width * 0.31
                    y: height * 0.23
                }

                PathLine {
                    x: width * 0.31
                    y: height * 0.17
                }

                PathLine {
                    x: width * 0.45
                    y: height * 0.03
                }

                PathLine {
                    x: width * 0.41
                    y: height * 0.03
                }

                PathLine {
                    x: width * 0
                    y: height * 0.49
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

        }

        Shape {
            width: root.btnWidth
            height: root.btnHeight

            ShapePath {
                strokeWidth: root.btnStroke
                strokeColor: root.btnBorder
                joinStyle: ShapePath.RoundJoin
                startX: width * (1 - 0)
                startY: height * 0.49

                PathLine {
                    x: width * (1 - 0)
                    y: height * 0.54
                }

                PathLine {
                    x: width * (1 - 0.42)
                    y: height * 1
                }

                PathLine {
                    x: width * (1 - 0.45)
                    y: height * 1
                }

                PathLine {
                    x: width * (1 - 0.31)
                    y: height * 0.84
                }

                PathLine {
                    x: width * (1 - 0.31)
                    y: height * 0.78
                }

                PathLine {
                    x: width * (1 - 0.47)
                    y: height * 0.6
                }

                PathLine {
                    x: width * (1 - 0.47)
                    y: height * 0.4
                }

                PathLine {
                    x: width * (1 - 0.31)
                    y: height * 0.23
                }

                PathLine {
                    x: width * (1 - 0.31)
                    y: height * 0.17
                }

                PathLine {
                    x: width * (1 - 0.45)
                    y: height * 0.03
                }

                PathLine {
                    x: width * (1 - 0.41)
                    y: height * 0.03
                }

                PathLine {
                    x: width * (1 - 0)
                    y: height * 0.49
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

        }

    }

}
