import QtCore
import QtQuick
import Quickshell.Io
import qs.states

Item {
    id: root

    property alias model: playlistModel
    property string songArtist: ""
    property string songTitle: ""
    property string currentSong: ""
    property bool notifPending: false
    property string coverPath: defaultCover
    readonly property string cover: "/tmp/.music_cover.jpg"
    readonly property string tmp: "/tmp/.music_cover_raw.png"
    readonly property string defaultCover: StandardPaths.writableLocation(StandardPaths.HomeLocation) + "/.config/quickshell/assets/icons/lock-user.png"
    readonly property string musicDir: StandardPaths.writableLocation(StandardPaths.MusicLocation)

    function refreshPlaylist() {
        if (!playlistProc.running)
            playlistProc.running = true;

    }

    function refreshCurrent() {
        if (!currentSongProc.running)
            currentSongProc.running = true;

    }

    function updateCover() {
        if (!mpcProcess.running)
            mpcProcess.running = true;

    }

    function play(pos) {
        playSongProc.pos = pos;
        playSongProc.running = true;
    }

    function stop() {
        stopProc.running = true;
    }

    function sendNotif() {
        if (!notifPending)
            return ;

        notifPending = false;
        notifyProc.running = true;
    }

    Component.onCompleted: {
        refreshPlaylist();
        refreshCurrent();
    }

    ListModel {
        id: playlistModel
    }

    Process {
        id: playlistProc

        command: ["sh", "-c", "export MPD_HOST=127.0.0.1; export MPD_PORT=6600; mpc playlist"]
        onStarted: playlistModel.clear()

        stdout: SplitParser {
            onRead: (line) => {
                const t = line.trim();
                if (!t)
                    return ;

                playlistModel.append({
                    "position": playlistModel.count + 1,
                    "title": t
                });
            }
        }

    }

    Process {
        id: currentSongProc

        command: ["sh", "-c", "export MPD_HOST=127.0.0.1; export MPD_PORT=6600; mpc --format \"[%artist% - ]%title%\" current"]

        stdout: SplitParser {
            onRead: (line) => {
                const t = line.trim();
                if (!t)
                    return ;

                // stop duplicate read
                if (t === root.currentSong)
                    return ;

                root.currentSong = t;
                root.notifPending = true;
                if (t.includes(" - ")) {
                    const p = t.split(" - ");
                    songArtist = p[0];
                    songTitle = p.slice(1).join(" - ");
                } else {
                    songArtist = "";
                    songTitle = t;
                }
                updateCover();
            }
        }

    }

    Process {
        id: mpcProcess

        property string currentFile: ""

        command: ["mpc", "--format", "%file%", "current"]
        onExited: function(exitCode) {
            let file = mpcProcess.currentFile;
            if (!file || file.startsWith("http")) {
                root.coverPath = root.defaultCover;
                sendNotif();
                return ;
            }
            let songPath = root.musicDir + "/" + file;
            ffmpegProcess.songPath = songPath;
            ffmpegProcess.running = true;
        }

        stdout: SplitParser {
            onRead: (line) => {
                const value = line.trim();
                if (!value)
                    return ;

                mpcProcess.currentFile = value;
            }
        }

    }

    Process {
        id: ffmpegProcess

        property string songPath: ""

        command: ["ffmpeg", "-y", "-loglevel", "error", "-i", songPath, "-map", "0:v:0", root.tmp]
        onExited: function(exitCode) {
            if (exitCode === 0) {
                magickProcess.running = true;
            } else {
                root.coverPath = root.defaultCover;
                sendNotif();
            }
        }
    }

    Process {
        id: magickProcess

        command: ["magick", root.tmp, "-background", "#000000", "-alpha", "remove", "-alpha", "off", root.cover]
        onExited: function(exitCode) {
            if (exitCode === 0)
                root.coverPath = root.cover + "?t=" + Date.now();
            else
                root.coverPath = root.defaultCover;
            sendNotif();
        }
    }

    Process {
        id: notifyProc

        property string title: "Now Playing"
        property string body: songArtist ? songTitle + " - " + songArtist : songTitle
        property string icon: root.cover

        command: ["sh", "-c", "notify-send -a MPD -u low -i \"" + icon + "\" \"" + title + "\" \"" + body + "\""]
    }

    Process {
        id: playSongProc

        property int pos: -1

        command: ["sh", "-c", "export MPD_HOST=127.0.0.1; export MPD_PORT=6600; mpc play " + pos]
    }

    Process {
        id: stopProc

        command: ["sh", "-c", "export MPD_HOST=127.0.0.1; export MPD_PORT=6600; mpc stop"]
    }

    Timer {
        interval: 2000
        repeat: RadioStationState.radioStationActive
        running: RadioStationState.radioStationActive
        onTriggered: refreshCurrent()
    }

    Timer {
        interval: 3.6e+06
        repeat: RadioStationState.radioStationActive
        running: RadioStationState.radioStationActive
        onTriggered: refreshPlaylist()
    }

}
