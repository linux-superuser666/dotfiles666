import QtQuick
import QtQuick.Shapes
import qs.components.styles

Rectangle {
    id: root

    property int btnWidth: iconSize * 0.43
    property int btnHeight: iconSize * 0.38
    property int iconSize: 60
    property bool leftActive: false
    property bool rightActive: false
    property bool topActive: false
    property bool bottomActive: false
    property color iconColor: Colors.greyx

    width: root.iconSize
    height: root.iconSize
    color: "transparent"

    Rectangle {
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        width: root.btnWidth
        height: root.btnHeight
        color: "transparent"

        Shape {
            id: leftShape

            anchors.fill: parent

            ShapePath {
                strokeWidth: root.leftActive ? 0 : 1
                fillColor: root.leftActive ? root.iconColor : "transparent"
                strokeColor: root.iconColor
                startX: leftShape.width * 0
                startY: leftShape.height * 0.15

                PathLine {
                    x: leftShape.width * 0.15
                    y: leftShape.height * 0
                }

                PathLine {
                    x: leftShape.width * 0.59
                    y: leftShape.height * 0
                }

                PathLine {
                    x: leftShape.width * 1
                    y: leftShape.height * 0.36
                }

                PathLine {
                    x: leftShape.width * 1
                    y: leftShape.height * 0.64
                }

                PathLine {
                    x: leftShape.width * 0.6
                    y: leftShape.height * 1
                }

                PathLine {
                    x: leftShape.width * 0.15
                    y: leftShape.height * 1
                }

                PathLine {
                    x: leftShape.width * 0
                    y: leftShape.height * 0.85
                }

                PathLine {
                    x: leftShape.width * 0
                    y: leftShape.height * 0.15
                }

            }

        }

    }

    Rectangle {
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        width: root.btnWidth
        height: root.btnHeight
        color: "transparent"

        Shape {
            id: topShape

            anchors.fill: parent
            rotation: 90
            transformOrigin: Item.Center

            ShapePath {
                strokeWidth: root.topActive ? 0 : 1
                fillColor: root.topActive ? root.iconColor : "transparent"
                strokeColor: root.iconColor
                startX: topShape.width * 0
                startY: topShape.height * 0.15

                PathLine {
                    x: topShape.width * 0.15
                    y: topShape.height * 0
                }

                PathLine {
                    x: topShape.width * 0.59
                    y: topShape.height * 0
                }

                PathLine {
                    x: topShape.width * 1
                    y: topShape.height * 0.36
                }

                PathLine {
                    x: topShape.width * 1
                    y: topShape.height * 0.64
                }

                PathLine {
                    x: topShape.width * 0.6
                    y: topShape.height * 1
                }

                PathLine {
                    x: topShape.width * 0.15
                    y: topShape.height * 1
                }

                PathLine {
                    x: topShape.width * 0
                    y: topShape.height * 0.85
                }

                PathLine {
                    x: topShape.width * 0
                    y: topShape.height * 0.15
                }

            }

        }

    }

    Rectangle {
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        width: root.btnWidth
        height: root.btnHeight
        color: "transparent"

        Shape {
            id: rightShape

            anchors.fill: parent
            rotation: 180
            transformOrigin: Item.Center

            ShapePath {
                strokeWidth: root.rightActive ? 0 : 1
                fillColor: root.rightActive ? root.iconColor : "transparent"
                strokeColor: root.iconColor
                startX: rightShape.width * 0
                startY: rightShape.height * 0.15

                PathLine {
                    x: rightShape.width * 0.15
                    y: rightShape.height * 0
                }

                PathLine {
                    x: rightShape.width * 0.59
                    y: rightShape.height * 0
                }

                PathLine {
                    x: rightShape.width * 1
                    y: rightShape.height * 0.36
                }

                PathLine {
                    x: rightShape.width * 1
                    y: rightShape.height * 0.64
                }

                PathLine {
                    x: rightShape.width * 0.6
                    y: rightShape.height * 1
                }

                PathLine {
                    x: rightShape.width * 0.15
                    y: rightShape.height * 1
                }

                PathLine {
                    x: rightShape.width * 0
                    y: rightShape.height * 0.85
                }

                PathLine {
                    x: rightShape.width * 0
                    y: rightShape.height * 0.15
                }

            }

        }

    }

    Rectangle {
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        width: root.btnWidth
        height: root.btnHeight
        color: "transparent"

        Shape {
            id: bottomShape

            anchors.fill: parent
            rotation: 270
            transformOrigin: Item.Center

            ShapePath {
                strokeWidth: root.bottomActive ? 0 : 1
                fillColor: root.bottomActive ? root.iconColor : "transparent"
                strokeColor: root.iconColor
                startX: bottomShape.width * 0
                startY: bottomShape.height * 0.15

                PathLine {
                    x: bottomShape.width * 0.15
                    y: bottomShape.height * 0
                }

                PathLine {
                    x: bottomShape.width * 0.59
                    y: bottomShape.height * 0
                }

                PathLine {
                    x: bottomShape.width * 1
                    y: bottomShape.height * 0.36
                }

                PathLine {
                    x: bottomShape.width * 1
                    y: bottomShape.height * 0.64
                }

                PathLine {
                    x: bottomShape.width * 0.6
                    y: bottomShape.height * 1
                }

                PathLine {
                    x: bottomShape.width * 0.15
                    y: bottomShape.height * 1
                }

                PathLine {
                    x: bottomShape.width * 0
                    y: bottomShape.height * 0.85
                }

                PathLine {
                    x: bottomShape.width * 0
                    y: bottomShape.height * 0.15
                }

            }

        }

    }

}
