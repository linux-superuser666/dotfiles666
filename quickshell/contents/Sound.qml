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
import qs.components.decorations
import qs.components.fills
import qs.components.icons
import qs.components.presets
import qs.components.sliders
import qs.components.styles
import qs.components.texts
import qs.components.toggles
import qs.panels
import qs.scripts
import qs.services
import qs.states

ColumnLayout {
    id: root

    property bool show: false
    property int pageWidth: 660

    spacing: 5
    visible: root.show

    Process {
        id: wpctlSetProc
    }

    OptionsHeader {
        title: "Dynamic Range"
    }

    Rectangle {
        width: 670
        height: 30
        color: "transparent"

        RowLayout {
            anchors.fill: parent
            anchors.margins: 10

            Rajdhani {
                text: "Presets"
                color: Colors.redx
                size: Texts.sm
                fontWeight: "medium"
            }

            FillX {
            }

            PresetX {
                id: audioPresetControl

                Component.onCompleted: {
                    console.log("Trying to fetch ports from Pipewire node...");
                    if (Pipewire.defaultAudioSink) {
                        // ports array manual
                        let ports = [];
                        let p = Pipewire.defaultAudioSink.ports;
                        if (!p) {
                            console.log("Ports undefined, fallback to manual list");
                            ports = [{
                                "label": "Speakers",
                                "value": "analog-output-speaker"
                            }, {
                                "label": "Headphones",
                                "value": "analog-output-headphones"
                            }];
                        } else {
                            ports = p.map((port) => {
                                return ({
                                    "label": port.description,
                                    "value": port.name
                                });
                            });
                        }
                        presets = ports;
                        // set current active port index
                        if (Pipewire.defaultAudioSink.activePort) {
                            for (let i = 0; i < presets.length; i++) {
                                if (presets[i].value === Pipewire.defaultAudioSink.activePort.name) {
                                    presetIndex = i;
                                    break;
                                }
                            }
                        }
                    }
                }
                onPresetChanged: function(index, portName) {
                    if (!Pipewire.defaultAudioSink)
                        return ;

                    Quickshell.execDetached(["pactl", "set-sink-port", Pipewire.defaultAudioSink.name, portName]);
                }
            }

        }

    }

    ToggleRow {
        title: "Enable Controller Speaker"
        checked: true
        rowWidth: root.pageWidth
    }

    OptionsHeader {
        title: "Volume"
    }

    Rectangle {
        width: 670
        height: 300
        color: "transparent"

        ScrollView {
            id: control

            Layout.alignment: Qt.AlignTop
            width: 670
            height: 300
            contentWidth: availableWidth
            anchors.fill: parent

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 10
                spacing: 7

                // get a list of nodes that output to the default sink
                PwNodeLinkTracker {
                    id: linkTracker

                    node: Pipewire.defaultAudioSink
                }

                MixerEntry {
                    node: Pipewire.defaultAudioSink
                }

                Repeater {
                    model: linkTracker.linkGroups

                    MixerEntry {
                        required property PwLinkGroup modelData

                        // Each link group contains a source and a target.
                        // Since the target is the default sink, we want the source.
                        node: modelData.source
                    }

                }

            }

            ScrollBar.vertical: ScrollBar {
                parent: control
                x: control.mirrored ? 0 : control.width - width
                y: control.topPadding
                height: control.availableHeight
                active: active //hovered || pressed
            }

        }

    }

}
