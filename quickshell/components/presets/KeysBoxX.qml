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
import qs.scripts
import qs.services
import qs.states

SpinBox {
    id: control

    property int keys: 5

    value: control.keys
    editable: true
    implicitWidth: 300
    implicitHeight: 20

    background: Rectangle {
        implicitWidth: parent.width
        implicitHeight: parent.height
        color: "transparent"
        Layout.alignment: Qt.AlignCenter

        SliderFrame {
            anchors.fill: parent
            bgColor: Colors.blackx
            borderColor: Colors.redx30
            borderWidth: 1
        }

    }

    contentItem: TextInput {
        z: 2
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        anchors.centerIn: parent
        color: Colors.greyx
        text: control.textFromValue(control.value, control.locale)
        font: control.font
        readOnly: !control.editable
        validator: control.validator
    }

}
