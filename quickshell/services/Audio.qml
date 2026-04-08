import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Pipewire
pragma Singleton

QtObject {
    // =========================
    // BASIC
    // =========================
    // =========================
    // SAFE CONFIG (NO CRASH)
    // =========================
    // =========================
    // MIC ACCESS
    // =========================
    // =========================
    // HELPERS
    // =========================
    // =========================
    // SIGNAL
    // =========================
    // =========================
    // CONTROLS
    // =========================
    // =========================
    // TRACKER
    // =========================
    // =========================
    // VOLUME PROTECTION
    // =========================
    // =========================
    // RAMP TIMER
    // =========================
    // =========================
    // IPC
    // =========================

    id: root

    property PwNode sink: Pipewire.defaultAudioSink
    property PwNode source: Pipewire.defaultAudioSource
    property bool ready: sink && sink.ready ? sink.ready : false
    property real value: sink && sink.audio ? sink.audio.volume : 0
    readonly property real hardMaxValue: 2
    property bool micBeingAccessed: Pipewire.links.values.filter(function(link) {
        return !link.source.isStream && !link.source.isSink && link.target.isStream;
    }).length > 0
    property var outputAppNodes: root.appNodes(true)
    property var inputAppNodes: root.appNodes(false)
    property var outputDevices: root.devices(true)
    property var inputDevices: root.devices(false)
    property PwObjectTracker tracker
    property Connections volumeConn
    property real _rampTarget: 0
    property Timer rampTimer
    property IpcHandler ipc

    signal sinkProtectionTriggered(string reason)

    function cfg(path, fallback) {
        try {
            var obj = Config && Config.options ? Config.options : null;
            for (var i = 0; i < path.length; i++) {
                if (!obj)
                    return fallback;

                obj = obj[path[i]];
            }
            return obj !== undefined ? obj : fallback;
        } catch (e) {
            return fallback;
        }
    }

    function friendlyDeviceName(node) {
        return node ? (node.nickname || node.description || "Unknown") : "Unknown";
    }

    function appNodeDisplayName(node) {
        if (!node)
            return "Unknown";

        return ((node.properties && node.properties["application.name"]) || node.description || node.name || "Unknown");
    }

    function correctType(node, isSink) {
        return (node.isSink === isSink) && node.audio;
    }

    function appNodes(isSink) {
        return Pipewire.nodes.values.filter(function(node) {
            return root.correctType(node, isSink) && node.isStream;
        });
    }

    // function devices(isSink) {
    //     return Pipewire.nodes.values.filter(function(node) {
    //         return root.correctType(node, isSink) && !node.isStream;
    //     });
    // }
    function devices(isSink) {
        return Pipewire.nodes.values.filter(function(node) {
            return root.correctType(node, isSink) && !node.isStream;
        });
    }

    function _roundVolume(v) {
        return Math.round(v * 1000) / 1000;
    }

    function toggleMute() {
        if (root.sink && root.sink.audio)
            root.sink.audio.muted = !root.sink.audio.muted;

    }

    function toggleMicMute() {
        if (root.source && root.source.audio)
            root.source.audio.muted = !root.source.audio.muted;

    }

    function setDefaultSink(node) {
        Pipewire.preferredDefaultAudioSink = node;
    }

    function setDefaultSource(node) {
        Pipewire.preferredDefaultAudioSource = node;
    }

    function setSinkVolume(target, ramp) {
        if (ramp === undefined)
            ramp = true;

        if (!(root.sink && root.sink.audio))
            return ;

        var protectionEnabled = cfg(["audio", "protection", "enable"], false);
        var maxAllowed = cfg(["audio", "protection", "maxAllowed"], 100) / 100;
        var maxCap = protectionEnabled ? Math.min(maxAllowed, root.hardMaxValue) : root.hardMaxValue;
        var clamped = Math.max(0, Math.min(maxCap, target));
        if (!ramp || !protectionEnabled) {
            root.sink.audio.volume = clamped;
            return ;
        }
        root._rampTarget = clamped;
        rampTimer.restart();
    }

    function incrementVolume() {
        if (!(root.sink && root.sink.audio))
            return ;

        var current = root.sink.audio.volume;
        var protectionEnabled = cfg(["audio", "protection", "enable"], false);
        var step = protectionEnabled ? 0.02 : (current < 0.1 ? 0.01 : 0.02);
        var maxAllowed = cfg(["audio", "protection", "maxAllowed"], 100) / 100;
        var maxCap = protectionEnabled ? Math.min(maxAllowed, root.hardMaxValue) : root.hardMaxValue;
        root.setSinkVolume(Math.min(maxCap, current + step), true);
    }

    function decrementVolume() {
        if (!(root.sink && root.sink.audio))
            return ;

        var current = root.sink.audio.volume;
        var protectionEnabled = cfg(["audio", "protection", "enable"], false);
        var step = protectionEnabled ? 0.02 : (current <= 0.1 ? 0.01 : 0.02);
        root.setSinkVolume(Math.max(0, current - step), true);
    }

    tracker: PwObjectTracker {
        objects: [root.sink, root.source]
    }

    volumeConn: Connections {
        property real lastVolume: 0

        function onVolumeChanged() {
            if (!(root.sink && root.sink.audio))
                return ;

            var newVolume = root._roundVolume(root.sink.audio.volume);
            var maxAllowed = root.cfg(["audio", "protection", "maxAllowed"], 100) / 100;
            if (newVolume > Math.min(maxAllowed, root.hardMaxValue)) {
                root.sink.audio.volume = maxAllowed;
                root.sinkProtectionTriggered("Exceeded max");
            }
            lastVolume = root._roundVolume(root.sink.audio.volume);
        }

        target: root.sink && root.sink.audio ? root.sink.audio : null
    }

    rampTimer: Timer {
        interval: 16
        repeat: true
        running: false
        onTriggered: {
            if (!(root.sink && root.sink.audio)) {
                running = false;
                return ;
            }
            var current = root._roundVolume(root.sink.audio.volume);
            var diff = root._rampTarget - current;
            var step = 0.02;
            if (Math.abs(diff) <= step) {
                root.sink.audio.volume = root._rampTarget;
                running = false;
                return ;
            }
            root.sink.audio.volume = current + Math.sign(diff) * step;
        }
    }

    ipc: IpcHandler {
        function volumeUp() {
            root.incrementVolume();
        }

        function volumeDown() {
            root.decrementVolume();
        }

        function mute() {
            root.toggleMute();
        }

        function micMute() {
            root.toggleMicMute();
        }

        target: "audio"
    }

}
