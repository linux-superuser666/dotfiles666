import QtQuick
import QtQuick.Shapes
import qs.components.styles

Shape {
    id: root

    property bool active: false
    property int xSize: 30
    property int ySize: 45
    property color fills: Colors.redx40
    property color storkes: Colors.redx80

    width: root.xSize
    height: root.ySize
    opacity: 1
    visible: root.active

    ShapePath {
        strokeWidth: 1
        strokeColor: root.storkes
        fillColor: root.fills
        startX: width * 0.7
        startY: height * 0

        PathLine {
            x: width * 0.41
            y: height * 0.44
        }

        PathLine {
            x: width * 1
            y: height * 0.39
        }

        PathLine {
            x: width * 0.3
            y: height * 1
        }

        PathLine {
            x: width * 0.59
            y: height * 0.56
        }

        PathLine {
            x: width * 0
            y: height * 0.61
        }

        PathLine {
            x: width * 0.7
            y: height * 0
        }

    }

    SequentialAnimation on opacity {
        running: root.active
        loops: Animation.Infinite

        NumberAnimation {
            from: 1
            to: 0.2
            duration: 900
            easing.type: Easing.InOutQuad
        }

        NumberAnimation {
            from: 0.2
            to: 1
            duration: 900
            easing.type: Easing.InOutQuad
        }

    }

}
