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
    id: preset

    value: 100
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

    up.indicator: Rectangle {
        x: preset.mirrored ? 0 : parent.width - width
        implicitWidth: 25
        implicitHeight: 14
        height: implicitHeight
        anchors.verticalCenter: parent.verticalCenter
        color: "transparent"

        Rectangle {
            anchors.centerIn: parent
            width: 10
            height: 9
            color: "transparent"

            Cevron {
                anchors.fill: parent
                direction: "right"
            }

        }

    }

    down.indicator: Rectangle {
        x: preset.mirrored ? parent.width - width : 0
        implicitWidth: 25
        implicitHeight: 14
        height: implicitHeight
        color: "transparent"
        anchors.verticalCenter: parent.verticalCenter

        Rectangle {
            width: 10
            height: 9
            color: "transparent"
            anchors.centerIn: parent

            Cevron {
                anchors.fill: parent
                direction: "left"
            }

        }

    }

    contentItem: Text {
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        anchors.fill: parent
        color: Colors.greyx
        text: preset.value
    }

}
