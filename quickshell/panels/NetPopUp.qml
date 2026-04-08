import Qt5Compat.GraphicalEffects
import QtMultimedia
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Widgets
import qs.components.borders
import qs.components.buttons
import qs.components.icons
import qs.components.styles
import qs.components.texts
import qs.scripts
import qs.services
import qs.states

PanelWindow {
    id: root

    property string query: ""
    property bool anyPanelActive: NetworkState.netPopupVisible
    required property var screen
    property real binHeight: 0
    property real shakeOffset: 0
    property real connectionWidth: 0
    property real contentWidth: 0
    property var binFrames: ["10010", "10100", "10001", "01010", "10100"]
    property int binIndex: 0
    property bool animate: true

    visible: anyPanelActive || openAnim.running || closeAnim.running
    screen: screen
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Top
    implicitWidth: 290
    implicitHeight: 80
    onAnyPanelActiveChanged: {
        if (anyPanelActive) {
            binHeight = 0;
            connectionWidth = 0;
            contentWidth = 0;
            popUpIn.play();
            openAnim.start();
        } else {
            popUpOut.play();
            closeAnim.start();
        }
    }

    SequentialAnimation {
        id: openAnim

        onStopped: {
            shakeAnim.start();
        }

        PropertyAnimation {
            target: root
            property: "binHeight"
            to: 100
            duration: 300
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: root
            property: "connectionWidth"
            to: 250
            duration: 300
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: root
            property: "contentWidth"
            to: 245
            duration: 300
            easing.type: Easing.OutCubic
        }

    }

    SequentialAnimation {
        id: closeAnim

        PropertyAnimation {
            target: root
            property: "contentWidth"
            to: 0
            duration: 200
        }

        PropertyAnimation {
            target: root
            property: "connectionWidth"
            to: 0
            duration: 200
        }

        PropertyAnimation {
            target: root
            property: "binHeight"
            to: 0
            duration: 200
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

    SoundEffect {
        id: popUpOut

        source: "../assets/fx/hover.wav"
        volume: 0.8
    }

    SoundEffect {
        id: popUpIn

        source: "../assets/fx/hover.wav"
        volume: 0.8
    }

    margins {
        bottom: 40
        left: 180
    }

    anchors {
        left: true
        bottom: true
    }

    RowLayout {
        id: mainRow

        anchors.top: parent.top
        anchors.right: parent.right
        anchors.bottomMargin: 0
        anchors.rightMargin: 0 + root.shakeOffset

        ColumnLayout {
            spacing: 0
            Layout.preferredWidth: 30
            Layout.alignment: Qt.AlignTop

            Rectangle {
                width: 30
                Layout.alignment: Qt.AlignTop
                height: root.binHeight
                clip: true
                color: "transparent"

                ColumnLayout {
                    spacing: 2

                    BinLinesState {
                        animate: anyPanelActive
                    }

                    GlobeIcon {
                    }

                }

            }

        }

        Rectangle {
            width: 250
            height: 70
            color: "transparent"

            ColumnLayout {
                spacing: 3

                Rectangle {
                    height: 25
                    width: root.connectionWidth
                    clip: true
                    color: "transparent"

                    RowLayout {
                        spacing: 70

                        Orbitron {
                            text: "CONNECTION_D-BUS 1.001.1"
                            size: 8
                            color: Colors.redx70
                        }

                        Orbitron {
                            text: "iconsxxxxxx"
                            size: 8
                            color: Colors.redx70
                        }

                    }

                }

                Rectangle {
                    id: upDownNet

                    property var down: Traffic.formatSpeed(Traffic.rxRate)
                    property var up: Traffic.formatSpeed(Traffic.txRate)

                    // content
                    height: 30
                    width: root.contentWidth
                    clip: true
                    color: "transparent"
                    Layout.alignment: Qt.AlignTop | Qt.AlignRight

                    RowLayout {
                        Layout.fillWidth: true
                        anchors.verticalCenter: parent.verticalCenter
                        spacing: 6

                        Rajdhani {
                            text: "TX"
                            size: Texts.sm
                            fontWeight: "semibold"
                            color: Colors.cyanx
                        }

                        ArrowUp {
                            fillColor: Colors.yellow_goldx
                            width: 12
                            height: 8
                        }

                        Rajdhani {
                            text: upDownNet.up.value
                            size: Texts.sm
                            fontWeight: "semibold"
                            color: Colors.cyanx
                        }

                        Rajdhani {
                            text: "RX"
                            size: Texts.sm
                            fontWeight: "semibold"
                            color: Colors.cyanx
                        }

                        ArrowDown {
                            fillColor: Colors.redx
                            width: 12
                            height: 8
                        }

                        Rajdhani {
                            text: upDownNet.down.value
                            fontWeight: "semibold"
                            size: Texts.sm
                            color: Colors.cyanx
                        }

                        Rajdhani {
                            text: "PING"
                            fontWeight: "semibold"
                            size: Texts.sm
                            color: Colors.grey_mint_junglex
                        }

                        Rajdhani {
                            text: "00ms"
                            fontWeight: "semibold"
                            size: Texts.sm
                            color: Colors.orangex
                        }

                        Rectangle {
                            //border.width: 1
                            //border.color: Colors.redx
                            width: 40
                            height: 14
                            color: "transparent"
                            Layout.alignment: Qt.AlignTop | Qt.AlignRight

                            Rajdhani {
                                text: Network.active ? "wlan0" : (Network.activeEthernet ? "enp3s0" : "N/A")
                                size: Texts.sm
                                fontWeight: "bold"
                                uppercase: true
                                color: Colors.greyx
                            }

                        }

                    }

                }

            }

        }

    }

}
