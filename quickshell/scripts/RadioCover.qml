import QtCore
import QtQuick
import Quickshell
import Quickshell.Io

Item {
    id: root

    property string coverPath: defaultCover
    readonly property string cover: "/tmp/.music_cover.jpg"
    readonly property string tmp: "/tmp/.music_cover_raw.png"
    readonly property string defaultCover: StandardPaths.writableLocation(StandardPaths.HomeLocation) + "/.config/quickshell/assets/images/music.png"
    readonly property string musicDir: StandardPaths.writableLocation(StandardPaths.MusicLocation)

    function updateCover() {
        mpcProcess.running = true;
    }

    Process {
        id: mpcProcess

        command: ["mpc", "--format", "%file%", "current"]
        onExited: {
            let file = (stdout || "").trim();
            if (!file || file.startsWith("http")) {
                root.coverPath = root.defaultCover;
                return ;
            }
            let songPath = root.musicDir + "/" + file;
            if (!Qt.fileExists(songPath)) {
                root.coverPath = root.defaultCover;
                return ;
            }
            ffmpegProcess.songPath = songPath;
            ffmpegProcess.running = true;
        }
    }

    Process {
        id: ffmpegProcess

        property string songPath: ""

        command: ["ffmpeg", "-y", "-loglevel", "error", "-i", songPath, "-map", "0:v:0", root.tmp]
        onExited: {
            if (Qt.fileExists(root.tmp))
                magickProcess.running = true;
            else
                root.coverPath = root.defaultCover;
        }
    }

    Process {
        id: magickProcess

        command: ["magick", root.tmp, "-background", "#000000", "-alpha", "remove", "-alpha", "off", root.cover]
        onExited: {
            root.coverPath = Qt.fileExists(root.cover) ? root.cover : root.defaultCover;
        }
    }

}
