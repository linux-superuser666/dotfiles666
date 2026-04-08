import Qt5Compat.GraphicalEffects
import QtMultimedia
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Services.Pipewire
import Quickshell.Wayland
import Quickshell.Widgets
import qs.components.animations
import qs.components.borders
import qs.components.brackets
import qs.components.buttons
import qs.components.cells
import qs.components.fills
import qs.components.icons
import qs.components.presets
import qs.components.sliders
import qs.components.styles
import qs.components.texts
import qs.components.toggles
import qs.panels
import qs.scripts
import qs.services
import qs.states

Rectangle {
    id: root

    property bool show: true

    width: 660
    height: 350
    color: "transparent"
    visible: root.show

    ColumnLayout {
        Layout.alignment: Qt.AlignTop | Qt.AlignLeft
        spacing: 5

        ColumnLayout {
            spacing: 0

            Rectangle {
                width: 660
                height: 2
                color: Colors.greyx30
            }

            Rectangle {
                width: 660
                height: 25
                color: Colors.blackx40

                Rajdhani {
                    text: "System Info"
                    color: Colors.greyx
                    size: Texts.sm
                    pl: 10
                    fontWeight: "medium"
                }

            }

        }

        GridLayout {
            columns: 2
            rowSpacing: 0
            columnSpacing: 0

            ColumnLayout {
                Layout.alignment: Qt.AlignTop
                Layout.preferredWidth: 400
                Layout.preferredHeight: 60
                spacing: 5

                Orbitron {
                    text: "Cyberdeck"
                    pl: 10
                    uppercase: true
                    color: Colors.redx
                    size: Texts.xxl
                    fontWeight: "bold"
                }

                Rajdhani {
                    text: "OS: BlackArch (Cyberdeck)"
                    color: Colors.redx
                    size: Texts.sm
                    pl: 10
                    fontWeight: "medium"
                }

                Rajdhani {
                    text: "Host: ASUSTeK COMPUTER INC. X201EV"
                    color: Colors.redx
                    size: Texts.sm
                    pl: 10
                    fontWeight: "medium"
                }

                Rajdhani {
                    text: "Kernel: 6.18.13-arch1-1"
                    color: Colors.redx
                    size: Texts.sm
                    pl: 10
                    fontWeight: "medium"
                }

                Rajdhani {
                    text: "ackages: 2296 (pacman)"
                    color: Colors.redx
                    size: Texts.sm
                    pl: 10
                    fontWeight: "medium"
                }

                Rajdhani {
                    text: "Shell: bash 5.3.9"
                    color: Colors.redx
                    size: Texts.sm
                    pl: 10
                    fontWeight: "medium"
                }

                Rajdhani {
                    text: "Resolution: 1366x768"
                    color: Colors.redx
                    size: Texts.sm
                    pl: 10
                    fontWeight: "medium"
                }

                Rajdhani {
                    text: "WM: Hyprland"
                    color: Colors.redx
                    size: Texts.sm
                    pl: 10
                    fontWeight: "medium"
                }

                Rajdhani {
                    text: "Theme: Adwaita-dark [GTK2], Cyberdeck-Blackarch [GTK3]"
                    color: Colors.redx
                    size: Texts.sm
                    pl: 10
                    fontWeight: "medium"
                }

                Rajdhani {
                    text: "Icons: blackarch-icons [GTK2], BlackArch-Cyberdeck [GTK3]"
                    color: Colors.redx
                    size: Texts.sm
                    pl: 10
                    fontWeight: "medium"
                }

                Rajdhani {
                    text: "Terminal: kitty"
                    color: Colors.redx
                    size: Texts.sm
                    pl: 10
                    fontWeight: "medium"
                }

                Rajdhani {
                    text: "Terminal Font: JetBrainsMono Nerd Font 10.0"
                    color: Colors.redx
                    size: Texts.sm
                    pl: 10
                    fontWeight: "medium"
                }

                Rajdhani {
                    text: "CPU: Intel Celeron 1007U (2) @ 1.500GHz"
                    color: Colors.redx
                    size: Texts.sm
                    pl: 10
                    fontWeight: "medium"
                }

                Rajdhani {
                    text: "GPU: Intel VivoBook X202EV"
                    color: Colors.redx
                    size: Texts.sm
                    pl: 10
                    fontWeight: "medium"
                }

                Rajdhani {
                    text: "Memory: 2564MiB / 3796MiB"
                    color: Colors.redx
                    size: Texts.sm
                    pl: 10
                    fontWeight: "medium"
                }

            }

            ColumnLayout {
                Layout.preferredWidth: 260
                Layout.preferredHeight: 390
                spacing: 0

                Rectangle {
                    Layout.preferredWidth: 260
                    Layout.preferredHeight: 370
                    color: "transparent"
                    clip: true
                    Component.onCompleted: {
                        blinkSequence.start();
                        blinkSequenceTwo.start();
                    }

                    Image {
                        z: 3
                        source: "../assets/icons/ba-icon-big.png"
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.verticalCenter: parent.verticalCenter
                        sourceSize.width: 500
                        sourceSize.height: 320
                    }

                    Image {
                        id: layerOne

                        z: 2
                        source: "../assets/icons/ba-icon-big.png"
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.verticalCenter: parent.verticalCenter
                        sourceSize.width: 530
                        sourceSize.height: 340
                    }

                    Image {
                        id: layerTwo

                        z: 1
                        source: "../assets/icons/ba-icon-big.png"
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.verticalCenter: parent.verticalCenter
                        sourceSize.width: 520
                        sourceSize.height: 360
                    }

                    SequentialAnimation {
                        id: blinkSequence

                        loops: Animation.Infinite

                        PropertyAnimation {
                            target: layerOne
                            property: "opacity"
                            from: 0.3
                            to: 0
                            duration: 1000
                            loops: 3
                            easing.type: Easing.Linear
                        }

                    }

                    SequentialAnimation {
                        id: blinkSequenceTwo

                        loops: Animation.Infinite

                        PropertyAnimation {
                            target: layerTwo
                            property: "opacity"
                            from: 0.3
                            to: 0
                            duration: 1000
                            loops: 3
                            easing.type: Easing.Linear
                        }

                    }

                }

                TextGlitcher {
                    Layout.alignment: Qt.AlignCenter
                    displayText: "BlackArch Linux"
                    glitchWight: "bold"
                    displaySize: Texts.xl
                }

            }

        }

    }

}
