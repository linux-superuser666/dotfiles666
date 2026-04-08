import QtQuick
import QtQuick.Shapes
import qs.components.styles

Rectangle {
    id: root

    property int iconWidth: 33
    property int iconHeight: 31
    property color moonColor: Colors.redx
    property color sunColor: Colors.redx

    width: root.iconWidth
    height: root.iconHeight
    color: "transparent"

    Rectangle {
        width: root.iconWidth
        height: root.iconHeight
        color: "transparent"

        Shape {
            width: root.iconWidth
            height: root.iconHeight

            ShapePath {
                fillColor: root.moonColor
                strokeWidth: 0
                startX: width * 0.22
                startY: height * 0.15

                PathLine {
                    x: width * 0.3
                    y: height * 0.09
                }

                PathLine {
                    x: width * 0.39
                    y: height * 0.06
                }

                PathLine {
                    x: width * 0.5
                    y: height * 0.03
                }

                PathLine {
                    x: width * 0.66
                    y: height * 0.05
                }

                PathLine {
                    x: width * 0.77
                    y: height * 0.09
                }

                PathLine {
                    x: width * 0.85
                    y: height * 0.16
                }

                PathLine {
                    x: width * 0.93
                    y: height * 0.25
                }

                PathLine {
                    x: width * 0.97
                    y: height * 0.32
                }

                PathLine {
                    x: width * 1
                    y: height * 0.42
                }

                PathLine {
                    x: width * 1
                    y: height * 0.53
                }

                PathLine {
                    x: width * 1
                    y: height * 0.63
                }

                PathLine {
                    x: width * 0.96
                    y: height * 0.72
                }

                PathLine {
                    x: width * 0.9
                    y: height * 0.81
                }

                PathLine {
                    x: width * 0.8
                    y: height * 0.89
                }

                PathLine {
                    x: width * 0.67
                    y: height * 0.96
                }

                PathLine {
                    x: width * 0.55
                    y: height * 0.97
                }

                PathLine {
                    x: width * 0.41
                    y: height * 0.97
                }

                PathLine {
                    x: width * 0.31
                    y: height * 0.92
                }

                PathLine {
                    x: width * 0.25
                    y: height * 0.85
                }

                PathLine {
                    x: width * 0.34
                    y: height * 0.87
                }

                PathLine {
                    x: width * 0.42
                    y: height * 0.89
                }

                PathLine {
                    x: width * 0.56
                    y: height * 0.85
                }

                PathLine {
                    x: width * 0.65
                    y: height * 0.78
                }

                PathLine {
                    x: width * 0.73
                    y: height * 0.68
                }

                PathLine {
                    x: width * 0.78
                    y: height * 0.53
                }

                PathLine {
                    x: width * 0.77
                    y: height * 0.39
                }

                PathLine {
                    x: width * 0.71
                    y: height * 0.28
                }

                PathLine {
                    x: width * 0.62
                    y: height * 0.2
                }

                PathLine {
                    x: width * 0.51
                    y: height * 0.14
                }

                PathLine {
                    x: width * 0.39
                    y: height * 0.12
                }

                // kembali ke titik awal
                PathLine {
                    x: width * 0.22
                    y: height * 0.15
                }

            }

        }

    }

    Rectangle {
        width: root.iconWidth
        height: root.iconHeight
        color: "transparent"

        Shape {
            width: 30
            anchors.top: parent.top
            height: 35

            ShapePath {
                fillColor: root.sunColor
                strokeWidth: 0
                startX: width * 0.33
                startY: height * 0.37

                PathLine {
                    x: width * 0.39
                    y: height * 0.35
                }

                PathLine {
                    x: width * 0.45
                    y: height * 0.36
                }

                PathLine {
                    x: width * 0.39
                    y: height * 0.11
                }

                // kembali ke awal (tanpa PathClose)
                PathLine {
                    x: width * 0.33
                    y: height * 0.37
                }

            }

        }

        Shape {
            width: root.iconWidth
            height: root.iconHeight

            ShapePath {
                fillColor: root.sunColor
                strokeWidth: 0
                startX: width * 0.33
                startY: height * 0.64

                PathLine {
                    x: width * 0.39
                    y: height * 0.65
                }

                PathLine {
                    x: width * 0.45
                    y: height * 0.64
                }

                PathLine {
                    x: width * 0.39
                    y: height * 0.91
                }

                PathLine {
                    x: width * 0.33
                    y: height * 0.64
                }

            }

        }

        Shape {
            width: root.iconWidth
            height: root.iconHeight

            ShapePath {
                fillColor: root.sunColor
                strokeWidth: 0
                startX: width * 0.53
                startY: height * 0.44

                PathLine {
                    x: width * 0.55
                    y: height * 0.51
                }

                PathLine {
                    x: width * 0.53
                    y: height * 0.56
                }

                PathLine {
                    x: width * 0.77
                    y: height * 0.5
                }

                // kembali ke awal
                PathLine {
                    x: width * 0.53
                    y: height * 0.44
                }

            }

        }

        Shape {
            width: root.iconWidth
            height: root.iconHeight

            ShapePath {
                fillColor: root.sunColor
                strokeWidth: 0
                startX: width * 0.25
                startY: height * 0.44

                PathLine {
                    x: width * 0.24
                    y: height * 0.5
                }

                PathLine {
                    x: width * 0.25
                    y: height * 0.57
                }

                PathLine {
                    x: width * 0
                    y: height * 0.51
                }

                // kembali ke awal
                PathLine {
                    x: width * 0.25
                    y: height * 0.44
                }

            }

        }

        Shape {
            width: root.iconWidth
            height: root.iconHeight

            ShapePath {
                fillColor: root.sunColor
                strokeWidth: 0
                startX: width * 0.34
                startY: height * 0.36

                PathLine {
                    x: width * 0.29
                    y: height * 0.39
                }

                PathLine {
                    x: width * 0.25
                    y: height * 0.45
                }

                PathLine {
                    x: width * 0.11
                    y: height * 0.23
                }

                // kembali ke titik awal
                PathLine {
                    x: width * 0.34
                    y: height * 0.36
                }

            }

        }

        Shape {
            width: root.iconWidth
            height: root.iconHeight

            ShapePath {
                fillColor: root.sunColor
                strokeWidth: 0
                startX: width * 0.53
                startY: height * 0.45

                PathLine {
                    x: width * 0.49
                    y: height * 0.39
                }

                PathLine {
                    x: width * 0.45
                    y: height * 0.36
                }

                PathLine {
                    x: width * 0.66
                    y: height * 0.23
                }

                // kembali ke awal
                PathLine {
                    x: width * 0.53
                    y: height * 0.45
                }

            }

        }

        Shape {
            width: root.iconWidth
            height: root.iconHeight

            ShapePath {
                fillColor: root.sunColor
                strokeWidth: 0
                startX: width * 0.44
                startY: height * 0.64

                PathLine {
                    x: width * 0.49
                    y: height * 0.62
                }

                PathLine {
                    x: width * 0.52
                    y: height * 0.56
                }

                PathLine {
                    x: width * 0.66
                    y: height * 0.78
                }

                // kembali ke awal
                PathLine {
                    x: width * 0.44
                    y: height * 0.64
                }

            }

        }

        Shape {
            width: root.iconWidth
            height: root.iconHeight

            ShapePath {
                fillColor: root.sunColor
                strokeWidth: 0
                startX: width * 0.24
                startY: height * 0.56

                PathLine {
                    x: width * 0.28
                    y: height * 0.62
                }

                PathLine {
                    x: width * 0.33
                    y: height * 0.64
                }

                PathLine {
                    x: width * 0.11
                    y: height * 0.78
                }

                // kembali ke titik awal
                PathLine {
                    x: width * 0.24
                    y: height * 0.56
                }

            }

        }

        Shape {
            width: root.iconWidth
            height: root.iconHeight

            ShapePath {
                fillColor: root.sunColor
                strokeWidth: 0
                startX: width * 0.39 + Math.min(width, height) * 0.122
                startY: height * 0.51

                // setengah lingkaran atas
                PathArc {
                    x: width * 0.39 - Math.min(width, height) * 0.122
                    y: height * 0.51
                    radiusX: Math.min(width, height) * 0.122
                    radiusY: Math.min(width, height) * 0.122
                    useLargeArc: true
                }

                // setengah lingkaran bawah
                PathArc {
                    x: width * 0.39 + Math.min(width, height) * 0.122
                    y: height * 0.51
                    radiusX: Math.min(width, height) * 0.122
                    radiusY: Math.min(width, height) * 0.122
                    useLargeArc: true
                }

            }

        }

    }

}
