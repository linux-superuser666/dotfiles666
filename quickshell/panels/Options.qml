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
import qs.components.fills
import qs.components.icons
import qs.components.presets
import qs.components.sliders
import qs.components.styles
import qs.components.texts
import qs.components.toggles
import qs.contents
import qs.scripts
import qs.services
import qs.states

PanelWindow {
    id: root

    required property var screen
    property bool anyPanelActive: OptionState.optionsActive
    property real panelWidth: 700
    property real panelHeight: 470
    property real contentWidth: 670
    property real shakeOffset: 0
    property int currentPage: 1

    WlrLayershell.keyboardFocus: anyPanelActive
    screen: screen
    visible: anyPanelActive
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Top
    implicitWidth: 1366
    implicitHeight: 768
    onAnyPanelActiveChanged: {
        if (anyPanelActive)
            openAnim.start();
        else
            closeAnim.start();
    }

    SoundEffect {
        id: hoverSound

        source: "../assets/fx/hover.wav"
    }

    IpcHandler {
        function toggle() {
            OptionState.toggleOptions();
        }

        target: "options"
    }

    SequentialAnimation {
        id: openAnim

        onStopped: {
            shakeAnim.start();
        }

        PropertyAnimation {
            target: contentWrap
            property: "Layout.preferredWidth"
            to: root.contentWidth
            duration: 250
            easing.type: Easing.OutCubic
        }

    }

    SequentialAnimation {
        id: closeAnim

        onStopped: {
            OptionState.closeOptions();
        }

        PropertyAnimation {
            target: contentWrap
            property: "Layout.preferredWidth"
            to: 0
            duration: 250
            easing.type: Easing.OutCubic
        }

    }

    SequentialAnimation {
        id: shakeAnim

        loops: 3

        NumberAnimation {
            target: root
            property: "shakeOffset"
            to: -10
            duration: 30
        }

        NumberAnimation {
            target: root
            property: "shakeOffset"
            to: 10
            duration: 30
        }

        NumberAnimation {
            target: root
            property: "shakeOffset"
            to: -6
            duration: 30
        }

        NumberAnimation {
            target: root
            property: "shakeOffset"
            to: 6
            duration: 30
        }

        NumberAnimation {
            target: root
            property: "shakeOffset"
            to: 0
            duration: 30
        }

    }

    FocusScope {
        anchors.fill: parent
        focus: true
        Keys.onPressed: (event) => {
            if (!anyPanelActive)
                return ;

            if (event.key === Qt.Key_Escape && !closeAnim.running) {
                closeAnim.start();
                event.accepted = true;
            }
        }

        RowLayout {
            id: contentLayout

            anchors.top: parent.top
            anchors.right: parent.right
            anchors.bottomMargin: 0
            anchors.rightMargin: 0 + root.shakeOffset
            anchors.centerIn: parent
            spacing: 0

            NetLeftBracket {
                boxWidth: 10
                boxHeight: 350
                bgColor: Colors.redx80
                borderColor: "transparent"
                borderWidth: 0
                Layout.alignment: Qt.AlignBottom
            }

            Rectangle {
                id: contentWrap

                Layout.preferredWidth: root.contentWidth
                height: root.panelHeight
                color: Colors.blackx80
                border.color: Colors.redx80
                clip: true
                layer.enabled: true
                layer.smooth: true

                Rectangle {
                    id: netMain

                    width: root.contentWidth
                    height: 470
                    color: "transparent"

                    ColumnLayout {
                        anchors.fill: parent
                        spacing: 0
                        anchors.margins: 5

                        ListView {
                            id: sidebar

                            orientation: ListView.Horizontal
                            width: root.contentWidth
                            model: ["Interfaces", "Sound", "Graphics", "Key Binding", "System Info"]
                            spacing: 5

                            delegate: Rectangle {
                                width: menuTxt.width
                                height: 25
                                Layout.alignment: Qt.AlignCenter
                                color: "transparent"

                                Rajdhani {
                                    id: menuTxt

                                    pl: 4
                                    pr: 4
                                    anchors.centerIn: parent
                                    text: modelData
                                    color: index === root.currentPage ? Colors.greyx : Colors.redx
                                    size: Texts.sm
                                    uppercase: true
                                    fontWeight: "semibold"
                                }

                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: root.currentPage = index
                                }

                            }

                        }

                        Loader {
                            id: pageLoader

                            Layout.preferredWidth: root.contentWidth
                            Layout.fillHeight: true
                            sourceComponent: {
                                switch (root.currentPage) {
                                case 0:
                                    return interfacesPage;
                                case 1:
                                    return soundPage;
                                case 2:
                                    return graphicsPage;
                                case 3:
                                    return keybindPage;
                                case 4:
                                    return systemPage;
                                default:
                                    return systemPage;
                                }
                            }
                        }

                        Component {
                            id: interfacesPage

                            Interfaces {
                                id: ifaces

                                anchors.fill: parent
                                anchors.topMargin: 25
                                show: true
                            }

                        }

                        Component {
                            id: soundPage

                            Sound {
                                anchors.fill: parent
                                anchors.topMargin: 25
                                show: true
                            }

                        }

                        Component {
                            id: graphicsPage

                            Grapichs {
                                anchors.fill: parent
                                anchors.topMargin: 25
                                show: true
                            }

                        }

                        Component {
                            id: keybindPage

                            KeyBinds {
                                anchors.fill: parent
                                anchors.topMargin: 25
                                show: true
                            }

                        }

                        Component {
                            id: systemPage

                            SystemInf {
                                anchors.fill: parent
                                anchors.topMargin: 25
                                show: true
                            }

                        }

                    }

                }

                layer.effect: DropShadow {
                    samples: 17
                    source: contentWrap
                    horizontalOffset: 0
                    verticalOffset: 0
                    radius: 5
                    color: Colors.redx10
                }

            }

            Rectangle {
                width: 20
                height: root.panelHeight
                color: "transparent"

                Rectangle {
                    z: 2
                    width: 2
                    height: 270
                    color: Colors.blackx
                    anchors.verticalCenter: parent.verticalCenter
                }

                NetRightBracket {
                    z: 1
                    boxWidth: 20
                    boxHeight: root.panelHeight
                    bgColor: Colors.redx80
                    borderColor: "transparent"
                    borderWidth: 0
                }

            }

        }

    }

}
