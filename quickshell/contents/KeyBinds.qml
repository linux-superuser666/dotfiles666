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
import qs.components.actions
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
import qs.models
import qs.panels
import qs.scripts
import qs.services
import qs.states

Rectangle {
    id: root

    property bool show: true

    visible: root.show
    width: 660
    height: 440
    color: "transparent"
    clip: true

    ColumnLayout {
        spacing: 5

        ScrollView {
            id: control

            width: 660
            height: 350
            contentWidth: availableWidth

            ColumnLayout {
                anchors.fill: parent
                spacing: 7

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
                            pl: 5
                            text: "System Action"
                            color: Colors.greyx
                            size: Texts.sm
                            fontWeight: "medium"
                        }

                    }

                }

                ListView {
                    width: 660
                    height: 60
                    spacing: 5

                    model: SysActModel {
                    }

                    delegate: KeyBindBox {
                        required property string keyAct
                        required property string keyFirst
                        required property string keySecond

                        width: 660
                        action: keyAct
                        keyOneUse: true
                        keyOne: keyFirst
                        keyTwoUse: true
                        keyTwo: keySecond
                    }

                }

                ColumnLayout {
                    Layout.alignment: Qt.AlignTop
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
                            pl: 5
                            text: "Panel Action"
                            color: Colors.greyx
                            size: Texts.sm
                            fontWeight: "medium"
                        }

                    }

                }

                ListView {
                    width: 660
                    height: 250
                    spacing: 5

                    model: PanelActModel {
                    }

                    delegate: KeyBindBox {
                        required property string keyAct
                        required property string keyFirst
                        required property string keySecond

                        itemWidth: 660
                        itemHeight: 30
                        action: keyAct
                        keyOneUse: true
                        keyOne: keyFirst
                        keyTwoUse: true
                        keyTwo: keySecond
                    }

                }

            }

            ScrollBar.vertical: ScrollBar {
                parent: control
                x: control.mirrored ? 0 : control.width - width
                y: control.topPadding
                height: control.availableHeight
                active: true // hovered || pressed
            }

        }

    }

    Rectangle {
        z: 2
        width: 670
        height: 30
        color: Colors.blackx40
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter

        CybrButton {
            id: resetButton

            text: "DEFAULT"
            anchors.centerIn: parent
            btnColor: Colors.blackx80
            borderColor: Colors.redx40
            textColor: Colors.redx
            btnWidth: 120
            btnHeight: 25

            MouseArea {
                anchors.fill: parent
                onClicked: console.log("reset setting")
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
            }

        }

    }

}
