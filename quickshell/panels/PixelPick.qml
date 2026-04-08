import Qt5Compat.GraphicalEffects
import QtMultimedia
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
import qs.components.actions
import qs.components.brackets
import qs.components.buttons
import qs.components.icons
import qs.components.styles
import qs.components.texts
import qs.services
import qs.states

PanelWindow {
    id: root

    property bool anyPanelActive: PixelPickState.pixelPickActive
    required property var screen
    property bool keyboardMode: false
    property int currentIndex: 0
    property string currentColor: "#000000"

    WlrLayershell.keyboardFocus: anyPanelActive
    visible: anyPanelActive
    screen: screen
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Top
    implicitWidth: 1366
    implicitHeight: 768
    onVisibleChanged: {
        if (visible)
            picker.pick();

    }

    ColorPicker {
        id: picker

        onPicked: function(color) {
            root.currentColor = color;
        }
    }

    anchors {
        top: true
        right: true
        bottom: true
        left: true
    }

    IpcHandler {
        function toggle() {
            PixelPickState.togglePixelPick();
        }

        target: "pixelpick"
    }

    FocusScope {
        // centerBottom

        id: rootScope

        anchors.fill: parent
        focus: true
        Keys.onPressed: (event) => {
            if (!anyPanelActive)
                return ;

            keyboardMode = true;
            switch (event.key) {
            case Qt.Key_Escape:
                PixelPickState.closePixelPick();
                event.accepted = true;
                return ;
            }
            event.accepted = true;
        }

        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.DragCopyCursor
            onClicked: {
                picker.copyToClipboard();
                PixelPickState.closePixelPick();
            }
        }

    }

}
