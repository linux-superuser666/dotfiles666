import QtQuick
import QtQuick
import QtQuick.Layouts
import QtQuick.Shapes
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import qs.components.styles

PanelWindow {
    required property var screen
    property var binData: ["10011", "11001", "01110", "11010"]
    property var lines: ["", "", "", ""]

    function randomBin() {
        return binData[Math.floor(Math.random() * binData.length)];
    }

    WlrLayershell.layer: WlrLayer.Top
    screen: screen
    implicitHeight: 120
    implicitWidth: 25
    color: "transparent"

    margins {
        top: 130
        right: 18
    }

    Timer {
        interval: 8000
        running: true
        repeat: true
        onTriggered: {
            for (let i = 0; i < lines.length; i++) {
                lines[i] = randomBin();
            }
            lines = lines.slice();
        }
    }

    anchors {
        right: true
        top: true
    }

    ColumnLayout {
        spacing: 8

        Rectangle {
            height: 5
            width: 45
            color: "transparent"

            Text {
                id: lines1

                text: "-"
                color: Colors.redx
                font.pixelSize: 12
                font.family: "Rajdhani"
                font.bold: true
            }

            SequentialAnimation {
                loops: Animation.Infinite
                running: true

                ParallelAnimation {
                    PropertyAnimation {
                        target: lines1
                        property: "opacity"
                        from: 1
                        to: 0
                        duration: 1000
                        easing.type: Easing.InOutQuad
                    }

                }

                ParallelAnimation {
                    PropertyAnimation {
                        target: lines1
                        property: "opacity"
                        from: 0
                        to: 1
                        duration: 1000
                        easing.type: Easing.InOutQuad
                    }

                }

            }

        }

        Rectangle {
            id: binTopRight

            height: 80
            width: 45
            color: "transparent"

            ColumnLayout {
                anchors.left: parent.left
                spacing: 5

                Rectangle {
                    height: 40
                    width: 45
                    color: "transparent"

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 4
                        spacing: -3

                        Repeater {
                            model: lines.length

                            Text {
                                text: lines[index]
                                color: Colors.redx
                                font.pixelSize: 8
                                font.family: "Rajdhani"
                                font.bold: true
                            }

                        }

                    }

                }

                Rectangle {
                    height: 5
                    width: 45
                    color: "transparent"

                    Text {
                        id: lines2

                        text: "-"
                        color: Colors.redx
                        font.pixelSize: 12
                        font.family: "Rajdhani"
                        font.bold: true
                    }

                    SequentialAnimation {
                        loops: Animation.Infinite
                        running: true

                        ParallelAnimation {
                            PropertyAnimation {
                                target: lines2
                                property: "opacity"
                                from: 1
                                to: 0
                                duration: 1000
                                easing.type: Easing.InOutQuad
                            }

                        }

                        ParallelAnimation {
                            PropertyAnimation {
                                target: lines2
                                property: "opacity"
                                from: 0
                                to: 1
                                duration: 1000
                                easing.type: Easing.InOutQuad
                            }

                        }

                    }

                }

                Rectangle {
                    height: 40
                    width: 45
                    color: "transparent"

                    Column {
                        anchors.fill: parent
                        anchors.margins: 4
                        spacing: -3

                        Repeater {
                            model: lines.length

                            Text {
                                text: lines[index]
                                color: Colors.redx
                                font.pixelSize: 8
                                font.family: "Rajdhani"
                                font.bold: true
                            }

                        }

                    }

                }

            }

        }

        Rectangle {
            height: 5
            width: 45
            color: "transparent"

            Text {
                id: lines3

                text: "-"
                color: Colors.redx
                font.pixelSize: 12
                font.family: "Rajdhani"
                font.bold: true
            }

            SequentialAnimation {
                loops: Animation.Infinite
                running: true

                ParallelAnimation {
                    PropertyAnimation {
                        target: lines3
                        property: "opacity"
                        from: 1
                        to: 0
                        duration: 1000
                        easing.type: Easing.InOutQuad
                    }

                }

                ParallelAnimation {
                    PropertyAnimation {
                        target: lines3
                        property: "opacity"
                        from: 0
                        to: 1
                        duration: 1000
                        easing.type: Easing.InOutQuad
                    }

                }

            }

        }

    }

}
