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
import qs.components.decorations
import qs.components.fills
import qs.components.icons
import qs.components.presets
import qs.components.sliders
import qs.components.styles
import qs.components.texts
import qs.components.toggles

ColumnLayout {
    id: root

    property string title: "Themes"

    spacing: 0

    Rectangle {
        Layout.fillWidth: true
        height: 2
        color: Colors.greyx30
    }

    Rectangle {
        width: 660
        height: 25
        color: Colors.blackx40

        Rajdhani {
            pl: 5
            text: root.title
            color: Colors.greyx
            size: Texts.sm
            fontWeight: "medium"
        }

    }

}
