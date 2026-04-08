import QtQuick
import Quickshell.Io

Item {
    id: root

    property string color: ""
    property string hex: ""
    property string imagePath: ""

    signal picked(string color)

    function pick() {
        picker.running = false;
        picker.running = true;
    }

    function copyToClipboard() {
        clipboard.command = ["bash", "-c", "printf '%s' '" + root.color + "' | wl-copy"];
        clipboard.running = true;
    }

    function generatePreview() {
        preview.command = ["convert", "-size", "48x48", "xc:" + root.color, root.imagePath];
        preview.running = true;
    }

    function sendNotification() {
        notify.command = ["notify-send", "-h", "string:x-canonical-private-synchronous:sys-notify-picker", "-u", "low", "-i", root.imagePath, "PixelPick", root.color + " copied to clipboard"];
        notify.running = true;
    }

    Process {
        id: picker

        running: false
        command: ["hyprpicker"]

        stdout: SplitParser {
            onRead: function(line) {
                if (!line.trim())
                    return ;

                root.color = line.trim();
                root.hex = root.color.replace("#", "");
                root.imagePath = "/tmp/" + root.hex + ".png";
                root.picked(root.color);
                copyToClipboard();
                generatePreview();
            }
        }

    }

    Process {
        id: clipboard

        running: false
    }

    Process {
        id: preview

        running: false
        onExited: {
            sendNotification();
        }
    }

    Process {
        id: notify

        running: false
    }

}
