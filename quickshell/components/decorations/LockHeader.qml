import Qt5Compat.GraphicalEffects
import QtMultimedia
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Services.Pam
import Quickshell.Wayland
import Quickshell.Widgets
import qs.components.actions
import qs.components.animations
import qs.components.borders
import qs.components.brackets
import qs.components.buttons
import qs.components.decorations
import qs.components.fills
import qs.components.presets
import qs.components.sliders
import qs.components.styles
import qs.components.texts
import qs.components.toggles

GridLayout {
    columns: 4
    rowSpacing: 0
    columnSpacing: 2

    ColumnLayout {
        Layout.preferredWidth: 355
        Layout.preferredHeight: 40
        spacing: 0

        Rectangle {
            Layout.preferredWidth: 355
            Layout.preferredHeight: 40
            color: "transparent"

            Orbitron {
                z: 2
                size: Texts.base
                fontWeight: "bold"
                anchors.top: parent.top
                anchors.left: parent.left
                anchors.leftMargin: 28
                anchors.topMargin: 9
                text: "CYBERDECK "
                tracking: 2
                color: Colors.redx
            }

            ColumnLayout {
                z: 1
                spacing: 0

                Rectangle {
                    id: animBlinks

                    Component.onCompleted: blinkSequence.start()
                    width: 137
                    height: 20
                    color: "transparent"

                    Rectangle {
                        z: 2
                        anchors.top: parent.top
                        anchors.left: parent.left
                        anchors.leftMargin: 25
                        anchors.topMargin: 8
                        width: 137
                        height: 20
                        color: Colors.blackx
                    }

                    SequentialAnimation {
                        id: blinkSequence

                        loops: Animation.Infinite // repeat terus

                        PropertyAnimation {
                            target: animBlinks
                            property: "opacity"
                            from: 1
                            to: 0
                            duration: 100
                            loops: 3
                            easing.type: Easing.Linear
                        }

                        PropertyAnimation {
                            target: animBlinks
                            property: "opacity"
                            from: 0
                            to: 1
                            duration: 100
                            loops: 3
                            easing.type: Easing.Linear
                        }

                        PropertyAnimation {
                            target: animBlinks
                            property: "opacity"
                            to: 0
                            duration: 0
                        }

                        PauseAnimation {
                            duration: 5000
                        }

                        PropertyAnimation {
                            target: animBlinks
                            property: "opacity"
                            to: 1
                            duration: 0
                        }

                        PauseAnimation {
                            duration: 10000
                        }

                    }

                    ColumnLayout {
                        z: 1
                        spacing: 4

                        Repeater {
                            model: 7

                            Rectangle {
                                color: Colors.redx
                                width: 355
                                height: 2
                            }

                        }

                    }

                }

            }

        }

    }

    ColumnLayout {
        Layout.preferredWidth: 235

        Rectangle {
            color: "transparent"
            width: 235
            height: 40
            opacity: 1

            GridLayout {
                anchors.fill: parent
                columns: 14
                rows: 3
                rowSpacing: 15
                columnSpacing: 15

                Repeater {
                    model: 42

                    Rectangle {
                        color: "red"
                        width: 2
                        height: 2
                    }

                }

            }

        }

    }

    ColumnLayout {
        Layout.preferredWidth: 570
        Layout.preferredHeight: 40

        Rectangle {
            id: interfaceTitle

            layer.enabled: true
            layer.smooth: true
            Layout.alignment: Qt.AlignTop
            color: Colors.redx
            width: 570
            height: 25

            Rajdhani {
                anchors.centerIn: parent
                fontWeight: "semibold"
                color: Colors.blackx
                size: Texts.base
                uppercase: true
                text: "lockscreen Interface"
            }

            Rajdhani {
                anchors.left: parent.left
                anchors.bottom: parent.bottom
                anchors.bottomMargin: 1
                anchors.leftMargin: 4
                fontWeight: "bold"
                color: Colors.darkbluex
                size: Texts.xxxs
                uppercase: true
                text: "1000200850948349058  03724723423767120 1203129302 120391209310"
            }

            Rajdhani {
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                anchors.bottomMargin: 2
                anchors.rightMargin: 4
                fontWeight: "bold"
                color: Colors.darkbluex
                size: Texts.xxxs
                uppercase: true
                text: "12031 29302 1203912 1202009310"
            }

            layer.effect: DropShadow {
                source: interfaceTitle
                horizontalOffset: 0
                verticalOffset: 0
                samples: 10
                radius: 10
                color: Colors.redx40
            }

        }

    }

    ColumnLayout {
        Layout.preferredWidth: 200
        Layout.preferredHeight: 40

        Rectangle {
            //barcode
            Layout.alignment: Qt.AlignTop
            color: Colors.redx30
            width: 90
            height: 15
        }

    }

}
