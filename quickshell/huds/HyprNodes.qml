import Qt5Compat.GraphicalEffects
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.components.icons
import qs.components.styles
import qs.components.texts
import qs.states

PanelWindow {
    id: hyprPanel

    required property var screen
    property var wsNames: ["CYBERWARE", "INVENTORY", "CRAFTING", "NET", "JOURNAL", "MEDIA", "CODEX", "MESSAGE", "MACHINE"]
    property var wsIcons: [{
        "idle": "../assets/ws/ws1-idle.png",
        "occupied": "../assets/ws/ws1-occ.png",
        "active": "../assets/ws/ws1-act.png"
    }, {
        "idle": "../assets/ws/ws2-idle.png",
        "occupied": "../assets/ws/ws2-occ.png",
        "active": "../assets/ws/ws2-act.png"
    }, {
        "idle": "../assets/ws/ws3-idle.png",
        "occupied": "../assets/ws/ws3-occ.png",
        "active": "../assets/ws/ws3-act.png"
    }, {
        "idle": "../assets/ws/ws4-idle.png",
        "occupied": "../assets/ws/ws4-occ.png",
        "active": "../assets/ws/ws4-act.png"
    }, {
        "idle": "../assets/ws/ws5-idle.png",
        "occupied": "../assets/ws/ws5-occ.png",
        "active": "../assets/ws/ws5-act.png"
    }, {
        "idle": "../assets/ws/ws6-idle.png",
        "occupied": "../assets/ws/ws6-occ.png",
        "active": "../assets/ws/ws6-act.png"
    }, {
        "idle": "../assets/ws/ws7-idle.png",
        "occupied": "../assets/ws/ws7-occ.png",
        "active": "../assets/ws/ws7-act.png"
    }, {
        "idle": "../assets/ws/ws8-idle.png",
        "occupied": "../assets/ws/ws8-occ.png",
        "active": "../assets/ws/ws8-act.png"
    }, {
        "idle": "../assets/ws/ws9-idle.png",
        "occupied": "../assets/ws/ws9-occ.png",
        "active": "../assets/ws/ws9-act.png"
    }]

    screen: screen
    color: "transparent"
    implicitWidth: 750
    implicitHeight: 57
    WlrLayershell.layer: WlrLayer.Top
    visible: OptionState.showHyprNode

    margins {
        right: 20
        top: 5
    }

    anchors {
        right: true
        top: true
    }

    RowLayout {
        spacing: 0
        anchors.fill: parent

        Rectangle {
            width: 720
            height: 57
            color: "transparent"
            Layout.alignment: Qt.AlignTop

            ColumnLayout {
                anchors.fill: parent
                spacing: 0
                Layout.alignment: Qt.AlignRight | Qt.AlignTop

                Orbitron {
                    id: hyprnode

                    text: "hyper_nodes"
                    size: 5
                    fontWeight: "bold"
                    uppercase: true
                    color: Colors.yellow_goldx70
                    Layout.alignment: Qt.AlignRight | Qt.AlignTop
                    layer.enabled: true
                    layer.smooth: true

                    layer.effect: DropShadow {
                        samples: 17
                        source: hyprnode
                        horizontalOffset: 0
                        verticalOffset: 0
                        radius: 3
                        color: Colors.redx
                    }

                }

                RowLayout {
                    spacing: 20
                    Layout.alignment: Qt.AlignRight

                    Repeater {
                        model: Math.min(wsNames.length, wsIcons.length)

                        Rectangle {
                            property int wsId: index + 1
                            property var ws: {
                                var list = Hyprland.workspaces.values;
                                for (var i = 0; i < list.length; i++) {
                                    if (list[i].id === wsId)
                                        return list[i];

                                }
                                return undefined;
                            }
                            property bool focused: Hyprland.focusedWorkspace && Hyprland.focusedWorkspace.id === wsId
                            property bool occupied: ws !== undefined

                            color: "transparent"
                            height: 20
                            width: wsText.implicitWidth + 12

                            RowLayout {
                                anchors.centerIn: parent
                                spacing: 6

                                Image {
                                    id: wsIco

                                    width: 14
                                    height: 14
                                    fillMode: Image.PreserveAspectFit
                                    layer.enabled: true
                                    layer.smooth: true
                                    source: focused ? hyprPanel.wsIcons[index].active : occupied ? hyprPanel.wsIcons[index].occupied : hyprPanel.wsIcons[index].idle

                                    layer.effect: DropShadow {
                                        samples: 17
                                        source: wsIco
                                        horizontalOffset: 0
                                        verticalOffset: 0
                                        radius: 10
                                        color: focused ? Colors.whitex70 : Colors.redx70
                                    }

                                }

                                Rajdhani {
                                    id: wsText

                                    text: hyprPanel.wsNames[index]
                                    size: 14
                                    fontWeight: "medium"
                                    color: focused ? Colors.whitex : Colors.redx
                                    layer.enabled: true
                                    layer.smooth: true

                                    layer.effect: DropShadow {
                                        samples: 17
                                        source: wsText
                                        horizontalOffset: 0
                                        verticalOffset: 0
                                        radius: 10
                                        color: focused ? Colors.whitex : Colors.redx
                                    }

                                }

                            }

                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    var target = index + 1;
                                    var current = Hyprland.focusedWorkspace;
                                    if (!current || current.id !== target)
                                        Hyprland.dispatch("workspace " + String(target));

                                }
                            }

                        }

                    }

                }

                Rajdhani {
                    id: xwind

                    Layout.alignment: Qt.AlignRight | Qt.AlignTop
                    size: 12
                    color: Colors.greyx
                    layer.enabled: true
                    layer.smooth: true
                    text: {
                        var ws = Hyprland.focusedWorkspace;
                        if (!ws)
                            return "";

                        var hasWindow = false;
                        var toplevels = Hyprland.toplevels.values;
                        for (var i = 0; i < toplevels.length; i++) {
                            var t = toplevels[i];
                            if (t.workspace && t.workspace.id === ws.id) {
                                hasWindow = true;
                                break;
                            }
                        }
                        if (hasWindow && Hyprland.activeToplevel)
                            return Hyprland.activeToplevel.title.toUpperCase();

                        return "";
                    }

                    layer.effect: DropShadow {
                        samples: 17
                        source: xwind
                        horizontalOffset: 0
                        verticalOffset: 0
                        radius: 10
                        color: Colors.greyx
                    }

                }

            }

        }

        Rectangle {
            Layout.preferredWidth: 20
            Layout.alignment: Qt.AlignTop
            color: "transparent"

            ColumnLayout {
                spacing: 3

                Rectangle {
                    width: 20
                    height: 20
                    color: "transparent"

                    BinLines {
                    }

                }

                Rectangle {
                    width: 25
                    height: 17
                    color: "transparent"

                    Image {
                        width: 18
                        height: 18
                        fillMode: Image.PreserveAspectFit
                        source: "../assets/icons/wl-ico.png"
                    }

                }

            }

        }

    }

}
