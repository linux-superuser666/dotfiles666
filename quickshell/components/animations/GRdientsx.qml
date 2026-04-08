  gradient: Gradient {
                        orientation: Qt.Horizontal

                        GradientStop {
                            position: 0
                            color: Colors.redx10
                        }

                        GradientStop {
                            position: 0.5
                            color: Colors.redx30
                        }

                        GradientStop {
                            position: 1
                            color: Colors.redx10
                        }

                    }


                      Shape {
        width: root.btnSize
        height: root.btnSize
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter

        ShapePath {
            strokeWidth: 0
            fillColor: leftColor
            strokeColor: leftColor
            startX: width * 0
            startY: height * 0.15

            PathLine {
                x: width * 0.15
                y: height * 0
            }

            PathLine {
                x: width * 0.59
                y: height * 0
            }

            PathLine {
                x: width * 1
                y: height * 0.36
            }

            PathLine {
                x: width * 1
                y: height * 0.64
            }

            PathLine {
                x: width * 0.6
                y: height * 1
            }

            PathLine {
                x: width * 0.15
                y: height * 1
            }

            PathLine {
                x: width * 0
                y: height * 0.85
            }

            PathLine {
                x: width * 0
                y: height * 0.15
            }

        }

    }

    Shape {
        width: root.btnSize
        height: root.btnSize
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter

        ShapePath {
            strokeWidth: 0
            fillColor: rightColor
            strokeColor: rightColor
            startX: width * 0
            startY: height * 0.15

            PathLine {
                x: width * 0.15
                y: height * 0
            }

            PathLine {
                x: width * 0.59
                y: height * 0
            }

            PathLine {
                x: width * 1
                y: height * 0.36
            }

            PathLine {
                x: width * 1
                y: height * 0.64
            }

            PathLine {
                x: width * 0.6
                y: height * 1
            }

            PathLine {
                x: width * 0.15
                y: height * 1
            }

            PathLine {
                x: width * 0
                y: height * 0.85
            }

            PathLine {
                x: width * 0
                y: height * 0.15
            }

        }

        transform: Rotation {
            origin.x: width / 2
            origin.y: height / 2
            angle: 180
        }

    }

    Shape {
        width: root.btnSize
        height: root.btnSize
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter

        ShapePath {
            strokeWidth: 0
            fillColor: topColor
            strokeColor: topColor
            startX: width * 0
            startY: height * 0.15

            PathLine {
                x: width * 0.15
                y: height * 0
            }

            PathLine {
                x: width * 0.59
                y: height * 0
            }

            PathLine {
                x: width * 1
                y: height * 0.36
            }

            PathLine {
                x: width * 1
                y: height * 0.64
            }

            PathLine {
                x: width * 0.6
                y: height * 1
            }

            PathLine {
                x: width * 0.15
                y: height * 1
            }

            PathLine {
                x: width * 0
                y: height * 0.85
            }

            PathLine {
                x: width * 0
                y: height * 0.15
            }

        }

        transform: Rotation {
            origin.x: width / 2
            origin.y: height / 2
            angle: -90
        }

    }

    Shape {
        width: root.btnSize
        height: root.btnSize
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter

        ShapePath {
            strokeWidth: 0
            fillColor: bottomColor
            strokeColor: bottomColor
            startX: width * 0
            startY: height * 0.15

            PathLine {
                x: width * 0.15
                y: height * 0
            }

            PathLine {
                x: width * 0.59
                y: height * 0
            }

            PathLine {
                x: width * 1
                y: height * 0.36
            }

            PathLine {
                x: width * 1
                y: height * 0.64
            }

            PathLine {
                x: width * 0.6
                y: height * 1
            }

            PathLine {
                x: width * 0.15
                y: height * 1
            }

            PathLine {
                x: width * 0
                y: height * 0.85
            }

            PathLine {
                x: width * 0
                y: height * 0.15
            }

        }

        transform: Rotation {
            origin.x: width / 2
            origin.y: height / 2
            angle: 90
        }

    }
