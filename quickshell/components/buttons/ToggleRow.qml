import Qt5Compat.GraphicalEffects
import QtMultimedia
import QtQuick
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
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
import qs.components.decorations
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
    // 🔥 sync ke luar

    id: root

    property bool checked: false
    property bool hovered: false
    property int rowWidth: 660
    property int switchWidth: 75
    property int switchHeight: 24
    property color onColor: Colors.cyanx
    property color offColor: Colors.redx80
    property color borderColor: Colors.redx40
    property string title: "System Nodes"

    width: root.rowWidth
    height: root.switchHeight
    color: "transparent"

    SoundEffect {
        id: hoverSound

        source: "../../assets/fx/hover.wav"
    }

    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        onEntered: {
            root.hovered = true;
            hoverSound.play();
        }
        onExited: root.hovered = false
    }

    Rectangle {
        z: 1
        width: 300
        height: 5
        anchors.verticalCenter: parent.verticalCenter
        visible: root.hovered
        opacity: root.hovered ? 1 : 0

        Behavior on opacity {
            NumberAnimation {
                duration: 250
                easing.type: Easing.InOutQuad
            }

        }

        gradient: Gradient {
            orientation: Gradient.Horizontal

            GradientStop {
                position: 0
                color: "transparent"
            }

            GradientStop {
                position: 0.5
                color: Colors.greyx30
            }

            GradientStop {
                position: 1
                color: "transparent"
            }

        }

    }

    RowLayout {
        z: 2
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter

        Rajdhani {
            text: root.title
            pl: 10
            color: root.hovered ? Colors.greyx : Colors.redx
            size: Texts.sm
            fontWeight: "medium"
        }

        FillX {
        }

        SwitchDelegate {
            id: control

            checked: root.checked
            onCheckedChanged: {
                root.checked = checked;
            }
            text: control.checked ? "ON" : "OFF"
            font.family: "Rajdhani"
            font.weight: Font.DemiBold

            contentItem: Text {
                rightPadding: control.indicator.width + control.spacing
                text: control.text
                font: control.font
                opacity: enabled ? 1 : 0.3
                color: control.down ? Colors.greyx : Colors.redx
                elide: Text.ElideRight
                verticalAlignment: Text.AlignVCenter
            }

            indicator: Rectangle {
                implicitWidth: root.switchWidth
                implicitHeight: root.switchHeight
                x: control.width - width - control.rightPadding
                y: parent.height / 2 - height / 2
                color: control.checked ? Colors.blackx80 : Colors.blackx80

                ToggleSwitchFrame {
                    boxWidth: root.switchWidth
                    boxHeight: root.switchHeight
                    bgColor: Colors.blackx
                    borderColor: root.hovered ? Colors.greyx40 : root.borderColor
                    anchors.fill: parent
                    borderWidth: 1
                }

                Rectangle {
                    x: control.checked ? parent.width - width : 0
                    width: parent.width / 2
                    height: 18
                    anchors.verticalCenter: parent.verticalCenter
                    color: "transparent"

                    ToggleSwitchKnob {
                        anchors.leftMargin: 2
                        anchors.rightMargin: 3
                        anchors.bottomMargin: 1
                        anchors.fill: parent
                        bgColor: control.checked ? onColor : offColor
                        borderWidth: 0
                    }

                }

            }

            background: Rectangle {
                implicitWidth: 110
                implicitHeight: root.switchHeight
                visible: false
                color: "transparent"
            }

        }

    }

}
