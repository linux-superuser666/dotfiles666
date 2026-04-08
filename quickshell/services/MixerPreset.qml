pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Services.Pipewire

QtObject {
    id: root

    // ===== STATE =====
    property var audioSinks: []
    property var presets: []
    property int currentSinkId: -1

    // ===== BUILD SINK LIST =====
    function updateAudioSinks() {
        const result = []

        for (let i = 0; i < Pipewire.nodes.count; i++) {
            const n = Pipewire.nodes.get(i)

            if (n.type === PwNode.AudioSink) {
                result.push(n)
            }
        }

        audioSinks = result

        // mapping ke preset UI
        presets = result.map(n => ({
            label: formatLabel(n),
            value: n.id
        }))
    }

    // ===== FORMAT LABEL (🎧 / 🔊) =====
    function formatLabel(node) {
        const port = node.activePort?.name || ""

        if (port.includes("headphone") || port.includes("headset")) {
            return "🎧 " + (node.description || node.name)
        }

        return "🔊 " + (node.description || node.name)
    }

    // ===== SET DEFAULT SINK =====
    function setSink(id) {
        if (id === currentSinkId)
            return

        Pipewire.setDefaultAudioSink(id)
    }

    // ===== UPDATE DEFAULT =====
    function updateDefault() {
        currentSinkId = Pipewire.defaultAudioSink?.id || -1
    }

    // ===== INIT =====
    Component.onCompleted: {
        updateAudioSinks()
        updateDefault()
    }

    // ===== PIPEWIRE EVENTS =====
    property Connections pipewireConn: Connections {
        target: Pipewire

        function onDefaultAudioSinkChanged() {
            root.updateDefault()
        }
    }

    // ===== FALLBACK POLLING =====
    property Timer pollTimer: Timer {
        interval: 3000
        running: true
        repeat: true
        onTriggered: {
            root.updateAudioSinks()
        }
    }
}
