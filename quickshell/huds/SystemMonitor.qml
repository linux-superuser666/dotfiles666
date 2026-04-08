import Qt5Compat.GraphicalEffects
import QtMultimedia
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
import qs.components.cells
import qs.components.icons
import qs.components.styles
import qs.components.texts
import qs.services
import qs.states

PanelWindow {
    id: systemPanel

    screen: screen
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Top
    implicitWidth: 300
    implicitHeight: 60
    visible: OptionState.showSysNode

    margins {
        top: 5
        left: 20
    }

    anchors {
        left: true
        top: true
    }

    Cpu {
        id: cpu
    }

    Ram {
        id: ram
    }

    Swap {
        id: swap
    }

    Rectangle {
        width: systemPanel.width
        height: systemPanel.height
        color: "transparent"

        RowLayout {
            anchors.fill: parent
            spacing: 4

            Rectangle {
                Layout.preferredWidth: 20
                Layout.alignment: Qt.AlignTop
                color: "transparent"

                ColumnLayout {
                    spacing: 3

                    Rectangle {
                        //border.color: Colors.redx30
                        width: 20
                        height: 20
                        color: "transparent"

                        BinLines {
                        }

                    }

                    Rectangle {
                        width: 20
                        height: 23
                        color: "transparent"

                        Image {
                            width: 20
                            height: 21
                            fillMode: Image.PreserveAspectFit
                            source: "../assets/icons/ba-ico.png"
                        }

                    }

                }

            }

            Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.alignment: Qt.AlignTop
                color: "transparent"

                ColumnLayout {
                    anchors.fill: parent
                    spacing: 1

                    Orbitron {
                        id: systemnode

                        text: "system nodes 1.001.1"
                        size: 5
                        fontWeight: "bold"
                        uppercase: true
                        color: Colors.yellow_goldx70
                        layer.enabled: true
                        layer.smooth: true

                        layer.effect: DropShadow {
                            samples: 17
                            source: systemnode
                            horizontalOffset: 0
                            verticalOffset: 0
                            radius: 3
                            color: Colors.yellow_goldx70
                        }

                    }
                    // ⬅️ CONTENT

                    Rectangle {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        color: "transparent"
                        Layout.alignment: Qt.AlignTop

                        RowLayout {
                            spacing: 2
                            anchors.fill: parent

                            Rectangle {
                                id: cpuDigx

                                color: "transparent"
                                width: 30
                                height: 33
                                Layout.alignment: Qt.AlignTop
                                layer.enabled: true
                                layer.smooth: true

                                CpuCell {
                                    z: 1
                                    anchors.centerIn: parent
                                    boxWidth: 25
                                    boxHeight: 25
                                    borderColor: Colors.blackx
                                    bgColor: Colors.cyanx
                                }

                                CpuCell {
                                    z: 0
                                    anchors.centerIn: parent
                                    boxWidth: 29
                                    boxHeight: 31
                                    borderColor: Colors.greyx
                                }

                                Text {
                                    id: cpuPercentAvg

                                    z: 2
                                    anchors.centerIn: parent
                                    text: cpu.cpuUse
                                    color: Colors.darkbluex
                                    font.family: "Rajdhani"
                                    font.pixelSize: 13
                                    font.bold: true
                                }

                                layer.effect: DropShadow {
                                    samples: 17
                                    source: cpuDigx
                                    horizontalOffset: 0
                                    verticalOffset: 0
                                    radius: 7
                                    color: Colors.redx
                                }

                            }

                            ColumnLayout {
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                spacing: 3
                                Layout.alignment: Qt.AlignTop

                                Rectangle {
                                    id: cpuMinMAX

                                    color: "transparent"
                                    width: 150
                                    height: 3

                                    Rectangle {
                                        color: Colors.whitex40
                                        width: 150
                                        height: 3
                                        z: 1
                                    }

                                    Rectangle {
                                        id: swapInd

                                        color: Colors.greyx
                                        width: 150 * (swap.swapPercent / 100)
                                        height: 3
                                        z: 2
                                        layer.enabled: true
                                        layer.smooth: true

                                        layer.effect: DropShadow {
                                            samples: 17
                                            source: swapInd
                                            horizontalOffset: 0
                                            verticalOffset: 0
                                            radius: 5
                                            color: Colors.greyx
                                        }

                                    }

                                }

                                Rectangle {
                                    id: cpuAvgBar

                                    color: "transparent"
                                    width: 150
                                    height: 8

                                    ColumnLayout {
                                        spacing: -8

                                        CpuBar {
                                            id: cpuAvgBg

                                            fillColor: Colors.redx40
                                            boxWidth: 150
                                            boxHeight: 8
                                        }

                                        CpuBar {
                                            id: cpuAvgFg

                                            fillColor: Colors.cpu_avg_fg
                                            boxWidth: 150 * (cpu.cpuUse / 100)
                                            boxHeight: 8
                                            layer.enabled: true
                                            layer.smooth: true

                                            layer.effect: DropShadow {
                                                samples: 17
                                                source: cpuAvgFg
                                                horizontalOffset: 0
                                                verticalOffset: 0
                                                radius: 7
                                                color: Colors.redx
                                            }

                                        }

                                    }

                                }

                                Rectangle {
                                    //border.color: Colors.redx30
                                    width: 150
                                    height: 25
                                    color: "transparent"

                                    Rectangle {
                                        id: ramBarUsingPng

                                        width: 150
                                        height: 25
                                        color: "transparent"
                                        z: 2

                                        RowLayout {
                                            spacing: 2

                                            Repeater {
                                                model: 20

                                                Rectangle {
                                                    id: ramBars

                                                    width: 5
                                                    height: 20
                                                    color: "transparent"
                                                    layer.enabled: true
                                                    layer.smooth: true

                                                    RamBar {
                                                        width: 5
                                                        height: 20
                                                        barColor: index < ram.ramSlotsUsed ? Colors.redx : Colors.redx30
                                                    }

                                                    layer.effect: DropShadow {
                                                        samples: 17
                                                        source: ramBars
                                                        horizontalOffset: 0
                                                        verticalOffset: 0
                                                        radius: 7
                                                        color: Colors.redx
                                                    }

                                                }

                                            }

                                        }

                                    }

                                    Rectangle {
                                        id: swapBarUsingPng

                                        width: 150
                                        height: 20
                                        color: "transparent"
                                        z: 3

                                        RowLayout {
                                            spacing: 2

                                            Repeater {
                                                model: 20

                                                Rectangle {
                                                    visible: index < swap.swapSlotsUsed
                                                    width: 5
                                                    height: 20
                                                    color: "transparent"

                                                    RamBar {
                                                        barWidth: 5
                                                        barHeight: 20
                                                        barColor: Colors.greyx
                                                    }

                                                }

                                            }

                                        }

                                    }

                                }

                            }

                            Rectangle {
                                //border.color: Colors.redx30
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                color: "transparent"

                                RowLayout {
                                    spacing: 2

                                    Rajdhani {
                                        id: ramUsed

                                        Layout.alignment: Qt.AlignTop
                                        text: ram.ramUse
                                        size: 20
                                        fontWeight: "medium"
                                        layer.enabled: true
                                        layer.smooth: true

                                        layer.effect: DropShadow {
                                            samples: 17
                                            source: ramUsed
                                            horizontalOffset: 0
                                            verticalOffset: 0
                                            radius: 7
                                            color: Colors.redx
                                        }

                                    }

                                    Rajdhani {
                                        id: totalRams

                                        text: ram.totalRam
                                        Layout.alignment: Qt.AlignTop
                                        size: 12
                                        fontWeight: "medium"
                                        layer.enabled: true
                                        layer.smooth: true

                                        layer.effect: DropShadow {
                                            samples: 17
                                            source: totalRams
                                            horizontalOffset: 0
                                            verticalOffset: 0
                                            radius: 7
                                            color: Colors.redx
                                        }

                                    }

                                }

                            }

                        }

                    }

                }

            }

        }

    }

}
