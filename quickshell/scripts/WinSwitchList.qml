import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
import qs.states

Item {
    id: root

    property var windows: []
    property string buffer: ""

    function refresh() {
        if (proc.running)
            return ;

        buffer = "";
        proc.running = true;
    }

    Component.onCompleted: refresh()

    Timer {
        id: refreshTimer

        interval: 1000
        repeat: false
        running: AppSwitchState.appSwitchActive
        triggeredOnStart: false
        onTriggered: {
            refresh();
        }
    }

    Process {
        id: proc

        command: ["sh", "-c", "hyprctl clients -j"]
        running: false
        onExited: {
            //console.log("Loaded windows:", windows.length);
            try {
                root.windows = JSON.parse(buffer);
            } catch (e) {
                console.warn("JSON parse error", e);
            }
        }

        stdout: SplitParser {
            onRead: (data) => {
                return buffer += data;
            }
        }

    }

}
