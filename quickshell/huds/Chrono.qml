import Qt5Compat.GraphicalEffects
import QtMultimedia
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
import qs.components.fills
import qs.components.icons
import qs.components.styles
import qs.components.texts
import qs.states

PanelWindow {
    id: chronoPanel

    required property var screen
    property string uptimeText: "--:--:--"

    screen: screen
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Top
    implicitWidth: 140
    implicitHeight: 58
    visible: OptionState.showChrNode

    margins {
        right: 20
        bottom: 1
    }

    Timer {
        id: uptimeTimer

        interval: 1000
        repeat: true
        running: timeTxt.mode === 2
        onTriggered: uptimeProc.running = true
    }

    Connections {
        function onModeChanged() {
            if (timeTxt.mode === 2)
                uptimeProc.running = true;
            else
                uptimeProc.running = false;
        }

        target: timeTxt
    }

    Process {
        id: uptimeProc

        command: ["sh", "-c", "awk '{ t=$1; printf \"%02d:%02d:%02d\", int(t/3600), int(t%3600/60), int(t%60) }' /proc/uptime"]
        running: uptimeTimer.running

        stdout: SplitParser {
            onRead: (line) => {
                return uptimeText = line.trim();
            }
        }

    }

    SystemClock {
        id: clock

        precision: SystemClock.Seconds
    }

    anchors {
        right: true
        bottom: true
    }

    Rectangle {
        id: choroRight

        anchors.fill: parent
        color: "transparent"
        Layout.fillWidth: true
        height: 58

        RowLayout {
            anchors.fill: parent
            spacing: 5

            Rectangle {
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignTop | Qt.AlignRight
                color: "transparent"

                ColumnLayout {
                    anchors.fill: parent
                    spacing: 8

                    Orbitron {
                        id: chronos

                        text: "connection CHRONO 1.001.1"
                        size: 5
                        fontWeight: "bold"
                        uppercase: true
                        color: Colors.yellow_goldx70
                        Layout.alignment: Qt.AlignTop | Qt.AlignRight
                        layer.enabled: true
                        layer.smooth: true

                        layer.effect: DropShadow {
                            samples: 17
                            source: chronos
                            horizontalOffset: 0
                            verticalOffset: 0
                            radius: 7
                            color: Colors.yellow_goldx
                        }

                    }
                    // ⬅️ CONTENT

                    Rectangle {
                        height: 42
                        width: 93
                        Layout.alignment: Qt.AlignTop | Qt.AlignRight
                        color: "transparent"

                        RowLayout {
                            spacing: 4

                            Rectangle {
                                width: 93
                                height: 30
                                color: "transparent"
                                Layout.alignment: Qt.AlignRight

                                Rectangle {
                                    width: 70
                                    height: 41
                                    anchors.centerIn: parent
                                    color: "transparent"

                                    ColumnLayout {
                                        spacing: 0
                                        height: 41

                                        RowLayout {
                                            spacing: 0
                                            width: 70

                                            Orbitron {
                                                text: "10110101"
                                                size: 3
                                            }

                                            Rectangle {
                                                width: 43
                                            }

                                            Orbitron {
                                                text: "10110101"
                                                size: 3
                                            }

                                        }

                                        FillY {
                                        }

                                        RowLayout {
                                            spacing: 0
                                            width: 70

                                            Orbitron {
                                                text: "10110101"
                                                size: 3
                                            }

                                            Rectangle {
                                                width: 43
                                            }

                                            Orbitron {
                                                text: "10110101"
                                                size: 3
                                            }

                                        }

                                    }

                                }

                                Rectangle {
                                    id: timeFrame

                                    width: 90
                                    height: 16
                                    anchors.centerIn: parent
                                    color: "transparent"

                                    RowLayout {
                                        spacing: 0
                                        width: 90

                                        Rectangle {
                                            width: 6
                                            radius: 1
                                            height: 10
                                            color: Colors.redx70
                                        }

                                        FillX {
                                        }

                                        Rectangle {
                                            width: 6
                                            radius: 1
                                            height: 10
                                            color: Colors.redx70
                                        }

                                    }

                                }

                                Rectangle {
                                    id: chronoBox

                                    radius: 3
                                    width: 73
                                    height: 33
                                    color: Colors.redx70
                                    anchors.centerIn: parent
                                    layer.enabled: true
                                    layer.smooth: true

                                    layer.effect: DropShadow {
                                        samples: 17
                                        source: chronoBox
                                        horizontalOffset: 0
                                        verticalOffset: 0
                                        radius: 7
                                        color: Colors.redx
                                    }

                                }

                                Text {
                                    id: timeTxt

                                    property int mode: 0

                                    anchors.centerIn: parent
                                    font.pixelSize: 17
                                    font.family: "DS-Digital"
                                    font.bold: true
                                    color: Colors.cyanx
                                    text: mode === 0 ? Qt.formatDateTime(clock.date, clock.seconds % 2 === 0 ? "hh mm AP" : "hh:mm AP") : mode === 1 ? Qt.formatDateTime(clock.date, "dd-MM-yy") : uptimeText

                                    MouseArea {
                                        anchors.fill: parent
                                        acceptedButtons: Qt.LeftButton | Qt.RightButton
                                        cursorShape: Qt.PointingHandCursor
                                        onPressed: (mouse) => {
                                            if (mouse.button === Qt.RightButton)
                                                ChronoState.showCalendarPopup();
                                            else if (mouse.button === Qt.LeftButton)
                                                timeTxt.mode = (timeTxt.mode + 1) % 3;
                                        }
                                    }

                                }

                                SequentialAnimation {
                                    loops: Animation.Infinite
                                    running: true

                                    ParallelAnimation {
                                        PropertyAnimation {
                                            target: timeFrame
                                            property: "opacity"
                                            from: 1
                                            to: 0
                                            duration: 1000
                                            easing.type: Easing.InOutQuad
                                        }

                                    }

                                    ParallelAnimation {
                                        PropertyAnimation {
                                            target: timeFrame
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

                }

            }

            Rectangle {
                Layout.preferredWidth: 25
                Layout.alignment: Qt.AlignTop
                color: "transparent"

                ColumnLayout {
                    spacing: 3

                    BinLines {
                    }

                    Rectangle {
                        width: 25
                        height: 40
                        color: "transparent"

                        Image {
                            width: 20
                            height: 25
                            fillMode: Image.PreserveAspectFit
                            source: "../assets/icons/hypr-ico.png"
                        }

                    }

                }

            }

        }

    }

}
