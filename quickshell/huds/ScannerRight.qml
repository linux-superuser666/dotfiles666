import QtQuick
import QtQuick
import QtQuick.Layouts
import QtQuick.Shapes
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import qs.components.decorations
import qs.components.styles

Rectangle {
    id: root

    property color bgColor: Qt.rgba(247, 80, 73, 0.2)
    property int boxY: 3
    property bool playScanner: true

    implicitHeight: 768
    implicitWidth: 20
    color: "transparent"

    RowLayout {
        id: row

        Layout.alignment: Qt.AlignRight | Qt.AlignTop
        spacing: 0

        Rectangle {
            height: 768
            width: 7
            color: "transparent"
            opacity: 1

            ScannerBg {
            }

            Item {
                id: scanArea

                anchors.fill: parent
                clip: true
            }

            Rectangle {
                id: scanUp

                opacity: 1
                width: topLeftCol.implicitWidth
                height: 40
                color: "transparent"

                ColumnLayout {
                    id: topLeftCol

                    Layout.alignment: Qt.AlignCenter
                    //anchors.horizontalCenter: parent.horizontalCenter
                    spacing: 2

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            opacity: 0.5
                            width: 1
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            opacity: 0.5
                            width: 3
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            opacity: 0.75
                            width: 1
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            opacity: 0.75
                            width: 3
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            opacity: 1
                            width: 2
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            opacity: 1
                            width: 2
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            opacity: 0.95
                            width: 2
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            opacity: 0.95
                            width: 2
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            opacity: 0.9
                            width: 3
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            opacity: 0.9
                            width: 1
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            width: 2
                            opacity: 0.8
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            width: 2
                            opacity: 0.8
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            width: 1
                            opacity: 0.7
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            opacity: 0.7
                            width: 3
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            width: 1
                            opacity: 0.6
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            width: 3
                            opacity: 0.6
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            opacity: 0.5
                            width: 2
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            width: 2
                            opacity: 0.5
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            width: 2
                            opacity: 0.4
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            width: 2
                            height: root.boxY
                            opacity: 0.4
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            width: 3
                            opacity: 0.3
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            width: 1
                            opacity: 0.3
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            opacity: 0.2
                            width: 2
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            width: 2
                            opacity: 0.2
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            opacity: 0.1
                            width: 1
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            opacity: 0.1
                            width: 3
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                }

            }

            // ================= GARIS BAWAH =================
            Rectangle {
                id: scanDown

                opacity: 1
                parent: scanArea
                width: botLeftCol.implicitWidth
                height: 40
                color: Qt.rgba(255, 255, 255, 0)
                y: (scanArea.height - height) / 2

                ColumnLayout {
                    id: botLeftCol

                    Layout.alignment: Qt.AlignCenter
                    //anchors.horizontalCenter: parent.horizontalCenter
                    spacing: 2

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            opacity: 0.1
                            width: 1
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            opacity: 0.1
                            width: 3
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            opacity: 0.1
                            width: 1
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            opacity: 0.1
                            width: 3
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            opacity: 0.2
                            width: 1
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            opacity: 0.2
                            width: 3
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            opacity: 0.3
                            width: 1
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            opacity: 0.3
                            width: 3
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            opacity: 0.4
                            width: 1
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            opacity: 0.4
                            width: 3
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            opacity: 0.5
                            width: 1
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            opacity: 0.5
                            width: 3
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            opacity: 0.6
                            width: 1
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            opacity: 0.6
                            width: 3
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            opacity: 0.7
                            width: 1
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            opacity: 0.7
                            width: 3
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            opacity: 0.8
                            width: 1
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            opacity: 0.8
                            width: 3
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            opacity: 0.9
                            width: 1
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            opacity: 0.9
                            width: 3
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            opacity: 1
                            width: 1
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            opacity: 1
                            width: 3
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            opacity: 0.75
                            width: 1
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            opacity: 0.75
                            width: 3
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            opacity: 0.5
                            width: 1
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            opacity: 0.5
                            width: 3
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                }

            }

            // ================= ANIMASI =================
            SequentialAnimation {
                running: root.playScanner
                loops: Animation.Infinite

                ParallelAnimation {
                    // KE ATAS
                    NumberAnimation {
                        target: scanUp
                        property: "y"
                        from: (scanArea.height - scanUp.height) / 2
                        to: -scanUp.height
                        duration: 4000
                        easing.type: Easing.Linear
                    }

                    // KE BAWAH
                    NumberAnimation {
                        target: scanDown
                        property: "y"
                        from: (scanArea.height - scanDown.height) / 2
                        to: scanArea.height
                        duration: 4000
                        easing.type: Easing.Linear
                    }

                }

                // ⏸️ DELAY SEBELUM RESET
                PauseAnimation {
                    duration: 3000 // 2 detik
                }

                // RESET TANPA ANIMASI
                ScriptAction {
                    script: {
                        scanUp.y = (scanArea.height - scanUp.height) / 2;
                        scanDown.y = (scanArea.height - scanDown.height) / 2;
                    }
                }

            }

        }

        Rectangle {
            Layout.alignment: Qt.AlignLeft | Qt.AlignTop
            height: 768
            color: "transparent"
            width: 10

            Text {
                text: "00032 05 54 DB CP 00032 05 54 DB CP"
                font.family: "Rajdhani"
                font.bold: true
                color: Qt.rgba(255, 0, 0, 0.5)
                font.pixelSize: 8
                anchors.centerIn: parent
                font.letterSpacing: 1
                rotation: 90
                transformOrigin: Item.Center
            }

        }

    }

}
