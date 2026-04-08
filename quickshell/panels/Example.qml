import Qt5Compat.GraphicalEffects
import QtMultimedia
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Widgets
import qs.components.actions
import qs.components.borders
import qs.components.buttons
import qs.components.decorations
import qs.components.fills
import qs.components.icons
import qs.components.styles
import qs.components.texts
import qs.scripts
import qs.states

PanelWindow {
    id: root

    property bool anyPanelActive: true
    required property var screen

    visible: anyPanelActive
    screen: screen
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Top
    implicitWidth: 20
    implicitHeight: 768

    anchors {
        left: true
        top: true
    }

    margins {
        top: 0
        left: 97
    }

}
