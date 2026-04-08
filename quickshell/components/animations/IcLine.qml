import QtQuick
import QtQuick.Shapes
import qs.components.styles

Shape {
    id: root

    readonly property real sourceWidth: 26.09
    readonly property real sourceHeight: 62.23
    // ===============================
    // PUBLIC COLOR CONTROL (WHITE DASH)
    // ===============================
    property color baseColor: Colors.redx30
    property color blinkColor: Colors.redx80
    property bool blinkEnabled: true
    // warna aktif
    property bool blinkState: true
    property color strokeColor: blinkEnabled ? (blinkState ? blinkColor : baseColor) : baseColor
    // ===============================
    // FLOW CONTROLLER
    // ===============================
    property real dashOffset1: 0
    property real dashOffset2: 0
    property real dashOffset3: 0
    property real dashOffset4: 0

    width: 26
    height: 62
    scale: Math.min(width / sourceWidth, height / sourceHeight)

    // timer blink toggle
    Timer {
        interval: 600
        running: blinkEnabled
        repeat: true
        onTriggered: root.blinkState = !root.blinkState
    }

    // =========================================
    // LINE 1
    // =========================================
    ShapePath {
        strokeColor: root.strokeColor
        strokeWidth: 1.2
        fillColor: "transparent"
        strokeStyle: ShapePath.DashLine
        dashPattern: [5, 5]
        dashOffset: root.dashOffset1
        startX: 24.19
        startY: 60.84

        PathLine {
            x: 24.19
            y: 57
        }

        PathLine {
            x: 22.6
            y: 55.38
        }

        PathLine {
            x: 22.6
            y: 19.61
        }

        PathLine {
            x: 20.81
            y: 17.82
        }

        PathLine {
            x: 18.91
            y: 15.92
        }

        PathLine {
            x: 17.12
            y: 14.13
        }

        PathLine {
            x: 15.34
            y: 12.35
        }

        PathLine {
            x: 10.34
            y: 7.35
        }

        PathLine {
            x: 10.34
            y: 5.12
        }

        PathLine {
            x: 7.73
            y: 2.52
        }

    }

    // =========================================
    // LINE 2
    // =========================================
    ShapePath {
        strokeColor: root.strokeColor
        strokeWidth: 1
        fillColor: "transparent"
        strokeStyle: ShapePath.DashLine
        dashPattern: [5, 5]
        dashOffset: root.dashOffset2
        startX: 22.4
        startY: 60.84

        PathLine {
            x: 22.4
            y: 57
        }

        PathLine {
            x: 20.81
            y: 55.41
        }

        PathLine {
            x: 20.81
            y: 20.62
        }

        PathLine {
            x: 18.9
            y: 18.71
        }

        PathLine {
            x: 17.11
            y: 16.92
        }

        PathLine {
            x: 15.33
            y: 15.14
        }

        PathLine {
            x: 9.25
            y: 9.06
        }

        PathLine {
            x: 9
            y: 6.54
        }

        PathLine {
            x: 6.32
            y: 3.93
        }

    }

    // =========================================
    // LINE 3
    // =========================================
    ShapePath {
        strokeColor: root.strokeColor
        strokeWidth: 1
        fillColor: "transparent"
        strokeStyle: ShapePath.DashLine
        dashPattern: [5, 5]
        dashOffset: root.dashOffset3
        startX: 18.62
        startY: 60.84

        PathLine {
            x: 18.62
            y: 57
        }

        PathLine {
            x: 17
            y: 55.38
        }

        PathLine {
            x: 17.07
            y: 24.55
        }

        PathLine {
            x: 17.07
            y: 22
        }

        PathLine {
            x: 15.29
            y: 20.21
        }

        PathLine {
            x: 6.43
            y: 11.31
        }

        PathLine {
            x: 6.43
            y: 9.06
        }

        PathLine {
            x: 3.79
            y: 6.46
        }

    }

    // =========================================
    // LINE 4
    // =========================================
    ShapePath {
        strokeColor: root.strokeColor
        strokeWidth: 1
        fillColor: "transparent"
        strokeStyle: ShapePath.DashLine
        dashPattern: [5, 5]
        dashOffset: root.dashOffset4
        startX: 20.41
        startY: 60.84

        PathLine {
            x: 20.41
            y: 57
        }

        PathLine {
            x: 18.82
            y: 55.41
        }

        PathLine {
            x: 18.88
            y: 26.36
        }

        PathLine {
            x: 18.88
            y: 23.79
        }

        PathLine {
            x: 17.1
            y: 22
        }

        PathLine {
            x: 15.31
            y: 20.21
        }

        PathLine {
            x: 7.67
            y: 10.06
        }

        PathLine {
            x: 7.67
            y: 7.81
        }

        PathLine {
            x: 5.06
            y: 5.19
        }

    }

    // animasi transisi warna halus
    Behavior on strokeColor {
        ColorAnimation {
            duration: 600
            easing.type: Easing.InOutQuad
        }

    }

    // ===============================
    // FLOW ANIMATION
    // ===============================
    NumberAnimation on dashOffset1 {
        from: 0
        to: 20
        duration: 1200
        loops: Animation.Infinite
    }

    NumberAnimation on dashOffset2 {
        from: 20
        to: 0
        duration: 1400
        loops: Animation.Infinite
    }

    NumberAnimation on dashOffset3 {
        from: 0
        to: 20
        duration: 1600
        loops: Animation.Infinite
    }

    NumberAnimation on dashOffset4 {
        from: 20
        to: 0
        duration: 1800
        loops: Animation.Infinite
    }

}
