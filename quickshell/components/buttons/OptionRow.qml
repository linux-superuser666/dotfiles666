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
    id: root

    property string title: "Presets"
    property string valueText: "Value"
    property int rowWidth: 660
    // 🔥 hover state
    property bool hovered: false

    width: rowWidth
    height: 20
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

    // 🔥 gradient line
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
        anchors.fill: parent
        z: 2

        Rajdhani {
            text: root.title
            z: 2
            pl: 10
            // 🔥 hover effect text
            color: root.hovered ? Colors.greyx : Colors.redx
            size: Texts.sm
            fontWeight: "medium"
        }

        FillX {
        }

        Rectangle {
            width: 300
            height: 20
            color: "transparent"

            Rajdhani {
                z: 2
                anchors.centerIn: parent
                text: root.valueText
                color: Colors.greyx
                fontWeight: "semibold"
            }

            PresetX {
                presetWidth: 300
                anchors.centerIn: parent
                // 🔥 hover effect border
                borderColor: root.hovered ? Colors.greyx40 : Colors.redx40
            }

        }

    }

}
