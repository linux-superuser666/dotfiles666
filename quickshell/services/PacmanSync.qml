import QtQuick
import Quickshell.Io

Item {
    id: root

    property int count: 0
    property var packages: []
    property int interval: 3.6e+06 // 1 Hour

    signal updated(int count, var packages)

    function refresh() {
        checkProc.running = false;
        checkProc.running = true;
    }

    Component.onCompleted: {
        refresh();
        timer.start();
    }

    Process {
        id: checkProc

        running: false
        command: ["bash", "-c", "checkupdates 2>/dev/null"]
        onExited: {
            root.count = root.packages.length;
            root.updated(root.count, root.packages);
            if (root.count > 0) {
                notifyProc.command = ["notify-send", "-i", Qt.resolvedUrl("../assets/icons/package.png"), "SYSTEM UPDATE AVAILABLE", root.count + " package(s) need update"];
                notifyProc.running = true;
            }
            root.packages = [];
        }

        stdout: SplitParser {
            onRead: function(line) {
                if (line.trim().length > 0)
                    root.packages.push(line.trim());

            }
        }

    }

    Process {
        id: notifyProc

        running: false
    }

    Timer {
        id: timer

        interval: root.interval
        repeat: true
        running: true
        onTriggered: root.refresh()
    }

}
