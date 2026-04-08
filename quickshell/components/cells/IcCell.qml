import QtQuick
import QtQuick.Shapes
import qs.components.styles

Shape {
    id: root

    property int iCWidth: 8
    property int iCHeight: 8
    property color iCColor: "transparent"
    property color iCLineColor: Colors.greyx30
    property real iCLineSize: 1
    // ukuran asli svg
    readonly property real sourceWidth: 170
    readonly property real sourceHeight: 170

    width: iCWidth
    height: iCHeight
    // 🔥 SCALE LANGSUNG DI SHAPE
    scale: Math.min(width / sourceWidth, height / sourceHeight)
    // supaya center
    x: (width - sourceWidth * scale) / 2
    y: (height - sourceHeight * scale) / 2

    // ==============================
    // PATH 1
    // ==============================
    ShapePath {
        strokeColor: root.iCLineColor
        strokeWidth: root.iCLineSize / root.scale // 🔥 penting
        fillColor: root.iCColor
        joinStyle: ShapePath.MiterJoin
        capStyle: ShapePath.FlatCap
        startX: 88
        startY: 32.58

        PathLine {
            x: 88
            y: 63.19
        }

        PathLine {
            x: 84.49
            y: 67.59
        }

        PathLine {
            x: 84.49
            y: 76.13
        }

        PathLine {
            x: 73.41
            y: 88
        }

        PathLine {
            x: 16.41
            y: 88
        }

        PathLine {
            x: 13.13
            y: 84.67
        }

        PathLine {
            x: 13.13
            y: 67.59
        }

        PathLine {
            x: 9.84
            y: 63.2
        }

        PathLine {
            x: 9.84
            y: 32.59
        }

        PathLine {
            x: 13.14
            y: 29.73
        }

        PathLine {
            x: 13.14
            y: 20.23
        }

        PathLine {
            x: 23.31
            y: 10.11
        }

        PathLine {
            x: 81
            y: 10.11
        }

        PathLine {
            x: 84.45
            y: 13.54
        }

        PathLine {
            x: 84.45
            y: 29.73
        }

        PathLine {
            x: 88
            y: 32.58
        }

    }

    // ==============================
    // PATH 2
    // ==============================
    ShapePath {
        strokeColor: root.iCLineColor
        strokeWidth: root.iCLineSize / root.scale // 🔥 penting
        fillColor: root.iCColor
        joinStyle: ShapePath.MiterJoin
        capStyle: ShapePath.FlatCap
        startX: 97.92
        startY: 17.12

        PathLine {
            x: 97.92
            y: 82.44
        }

        PathLine {
            x: 90.59
            y: 82.44
        }

        PathLine {
            x: 83
            y: 90.52
        }

        PathLine {
            x: 83
            y: 97.32
        }

        PathLine {
            x: 15.62
            y: 97.32
        }

        PathLine {
            x: 15.62
            y: 91.82
        }

        PathLine {
            x: 77.62
            y: 91.82
        }

        PathLine {
            x: 77.62
            y: 85.7
        }

        PathLine {
            x: 85.16
            y: 77.89
        }

        PathLine {
            x: 92.29
            y: 77.89
        }

        PathLine {
            x: 92.29
            y: 17.61
        }

        PathLine {
            x: 81.93
            y: 6.18
        }

        PathLine {
            x: 20.6
            y: 6.18
        }

        PathLine {
            x: 20.5
            y: 11.35
        }

        PathLine {
            x: 11.43
            y: 20.24
        }

        PathLine {
            x: 6.32
            y: 20.24
        }

        PathLine {
            x: 6.32
            y: 81.68
        }

        PathLine {
            x: 0.13
            y: 81.68
        }

        PathLine {
            x: 0.13
            y: 14.55
        }

        PathLine {
            x: 5.85
            y: 14.55
        }

        PathLine {
            x: 14.15
            y: 6.45
        }

        PathLine {
            x: 14
            y: 0.18
        }

        PathLine {
            x: 82.3
            y: 0.13
        }

        PathLine {
            x: 81.88
            y: 6.13
        }

        PathLine {
            x: 92.25
            y: 17.61
        }

        PathLine {
            x: 97.92
            y: 17.12
        }

    }

    // ==============================
    // PATH 3
    // ==============================
    ShapePath {
        strokeColor: root.iCLineColor
        strokeWidth: root.iCLineSize / root.scale // 🔥 penting
        fillColor: "transparent"
        startX: 6.08
        startY: 81.73

        PathLine {
            x: 15.77
            y: 92.09
        }

    }

}
