import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
import qs.components.styles
import qs.components.texts

Rectangle {
    id: root

    // Base size (ubah ini saja untuk scaling)
    property int iconSize: 120
    // Unit scaling berdasarkan desain awal 120px
    property real u: iconSize / 120
    property color iconColor: Colors.redx

    width: iconSize
    height: 50 * u
    color: "transparent"

    RowLayout {
        anchors.fill: parent
        spacing: 1 * u

        Rectangle {
            Layout.alignment: Qt.AlignTop
            width: 45 * u
            height: 30 * u
            color: "transparent"

            ColumnLayout {
                spacing: 0
                anchors.fill: parent

                // ===== ICON GRAPHIC =====
                Rectangle {
                    Layout.alignment: Qt.AlignTop
                    width: 45 * u
                    height: 18 * u
                    color: "transparent"

                    RowLayout {
                        anchors.fill: parent
                        spacing: 0

                        // BLOCK 1
                        Rectangle {
                            width: 10 * u
                            height: 18 * u
                            color: "transparent"

                            ColumnLayout {
                                spacing: 4 * u

                                Rectangle {
                                    width: 10 * u
                                    height: 2 * u
                                    color: root.iconColor
                                }

                                Rectangle {
                                    width: 10 * u
                                    height: 14 * u
                                    color: "transparent"

                                    ColumnLayout {
                                        spacing: 2 * u

                                        Repeater {
                                            model: 3

                                            Rectangle {
                                                width: 10 * u
                                                height: 2 * u
                                                color: root.iconColor
                                            }

                                        }

                                    }

                                }

                            }

                        }

                        // BLOCK 2
                        Rectangle {
                            width: 12 * u
                            height: 20 * u
                            color: "transparent"

                            ColumnLayout {
                                spacing: 2 * u

                                Rectangle {
                                    width: 12 * u
                                    height: 2 * u
                                    color: "transparent"
                                }

                                Repeater {
                                    model: 2

                                    Rectangle {
                                        width: 12 * u
                                        height: 2 * u
                                        color: root.iconColor
                                    }

                                }

                            }

                        }

                        // BLOCK 3
                        Rectangle {
                            width: 12 * u
                            height: 20 * u
                            color: "transparent"

                            ColumnLayout {
                                spacing: 3 * u

                                Rectangle {
                                    width: 12 * u
                                    height: 4 * u
                                    color: "transparent"
                                }

                                Repeater {
                                    model: 2

                                    Rectangle {
                                        width: 12 * u
                                        height: 2 * u
                                        color: root.iconColor
                                    }

                                }

                            }

                        }

                        // BLOCK 4
                        Rectangle {
                            width: 10 * u
                            height: 20 * u
                            color: "transparent"

                            ColumnLayout {
                                spacing: 1 * u

                                Rectangle {
                                    width: 10 * u
                                    height: 14 * u
                                    color: "transparent"

                                    ColumnLayout {
                                        spacing: 2 * u

                                        Repeater {
                                            model: 3

                                            Rectangle {
                                                width: 10 * u
                                                height: 2 * u
                                                color: root.iconColor
                                            }

                                        }

                                    }

                                }

                                Rectangle {
                                    width: 10 * u
                                    height: 2 * u
                                    color: root.iconColor
                                }

                            }

                        }

                    }

                }

                // ===== TEXT PROTOCOL =====
                Rectangle {
                    Layout.alignment: Qt.AlignTop
                    width: 45 * u
                    height: 8 * u
                    color: "transparent"

                    Text {
                        text: "protocol"
                        font.family: "Rajdhani"
                        font.pixelSize: 8 * u
                        color: root.iconColor
                        font.bold: true
                        font.letterSpacing: 1.2 * u
                        font.capitalization: Font.AllUppercase
                    }

                }

                Rectangle {
                    Layout.alignment: Qt.AlignTop
                    width: 45 * u
                    height: 8 * u
                    color: "transparent"

                    Text {
                        text: "6520-a44"
                        font.family: "Rajdhani"
                        font.pixelSize: 8 * u
                        color: root.iconColor
                        font.bold: true
                        font.letterSpacing: 1.2 * u
                        font.capitalization: Font.AllUppercase
                    }

                }

            }

        }

        // ===== RIGHT SIDE TEXT =====
        ColumnLayout {
            Layout.alignment: Qt.AlignTop
            spacing: 0

            Rajdhani {
                text: "only cc35 and dhsf"
                fontWeight: "bold"
                color: root.iconColor
                size: 7 * u
                uppercase: true
            }

            Rajdhani {
                text: "certified tech officer"
                fontWeight: "bold"
                size: 7 * u
                color: root.iconColor
                uppercase: true
            }

            Rajdhani {
                text: "may access, operate or"
                fontWeight: "bold"
                size: 7 * u
                color: root.iconColor
                uppercase: true
            }

            Rajdhani {
                text: "disable this device."
                fontWeight: "bold"
                size: 7 * u
                color: root.iconColor
                uppercase: true
            }

        }

    }

}
