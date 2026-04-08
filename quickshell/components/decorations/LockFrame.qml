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

Rectangle {
    id: frame

    anchors.centerIn: parent
    width: 1190
    height: 615
    color: "transparent"
    border.width: 1
    border.color: Colors.redx

    RowLayout {
        anchors.fill: parent
        spacing: 0

        Item {
            width: 300
            height: parent.height

            RowLayout {
                anchors.left: parent.left
                spacing: 0

                Rectangle {
                    width: 8
                    height: parent.height
                    color: "transparent"
                }

                AnimatedBorder {
                    baseWidth: 0
                    expand: 30
                    expandFromLeft: true
                    pathHeight: frame.height
                }

                Rectangle {
                    width: 25
                    height: parent.height
                    color: "transparent"
                }

                AnimatedBorder {
                    baseWidth: 0
                    expand: 40
                    expandFromLeft: true
                    pathHeight: frame.height
                }

                Rectangle {
                    width: 35
                    height: parent.height
                    color: "transparent"
                }

                AnimatedBorder {
                    baseWidth: 0
                    expand: 50
                    expandFromLeft: true
                    pathHeight: frame.height
                }

                Rectangle {
                    width: 55
                    height: parent.height
                    color: "transparent"
                }

                AnimatedBorder {
                    baseWidth: 0
                    expand: 60
                    expandFromLeft: true
                    pathHeight: frame.height
                }

            }

        }

        Item {
            Layout.fillWidth: true
        }

        Item {
            width: 300
            height: parent.height

            RowLayout {
                anchors.right: parent.right
                spacing: 0

                AnimatedBorder {
                    baseWidth: 0
                    expand: 60
                    expandFromLeft: false
                    pathHeight: frame.height
                }

                Rectangle {
                    width: 55
                    height: parent.height
                    color: "transparent"
                }

                AnimatedBorder {
                    baseWidth: 0
                    expand: 50
                    expandFromLeft: false
                    pathHeight: frame.height
                }

                Rectangle {
                    width: 35
                    height: parent.height
                    color: "transparent"
                }

                AnimatedBorder {
                    baseWidth: 0
                    expand: 40
                    expandFromLeft: false
                    pathHeight: frame.height
                }

                Rectangle {
                    width: 20
                    height: parent.height
                    color: "transparent"
                }

                AnimatedBorder {
                    baseWidth: 0
                    expand: 30
                    expandFromLeft: false
                    pathHeight: frame.height
                }

                Rectangle {
                    width: 6
                    height: parent.height
                    color: "transparent"
                }

            }

        }

    }

}
