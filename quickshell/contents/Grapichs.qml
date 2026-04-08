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
import qs.panels
import qs.scripts
import qs.services
import qs.states

Rectangle {
    id: root

    property bool show: false
    property int pageWidth: 660
    property int pageHeight: 470

    visible: root.show
    Layout.fillWidth: true
    Layout.fillHeight: true
    color: "transparent"

    Brightness {
        id: brightness
    }

    ColumnLayout {
        spacing: 5

        OptionsHeader {
            title: "Dynamic Range"
        }

        OptionRow {
            title: "Presets"
            valueText: "Primary Monitor"
            rowWidth: root.pageWidth
        }

        ToggleRow {
            title: "Enable Controller Screen"
            checked: true
            rowWidth: root.pageWidth
        }

        OptionsHeader {
            title: "Screen"
        }

        BrightnessMixer {
        }

        OptionRow {
            title: "Resolution"
            valueText: "1366 x 768"
            rowWidth: root.pageWidth
        }

    }

}
