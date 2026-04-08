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
import qs.components.actions
import qs.components.animations
import qs.components.borders
import qs.components.brackets
import qs.components.buttons
import qs.components.cells
import qs.components.icons
import qs.components.styles
import qs.components.texts
import qs.scripts
import qs.services
import qs.states

PanelWindow {
    id: root

    property string query: ""
    property bool anyPanelActive: ChronoState.calendarPopupVisible // ChronoState.showCalendarPopup //
    required property var screen
    property var binFrames: ["10010", "10100", "10001", "01010", "10100"]
    property int binIndex: 0
    property real shakeOffset: 0
    property bool animate: true

    visible: anyPanelActive
    screen: screen
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Top
    implicitWidth: 290
    implicitHeight: 200
    onAnyPanelActiveChanged: {
        if (anyPanelActive) {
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
            target: binLogo
            property: "height"
            to: 80
            duration: 250
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: binLogo
            property: "opacity"
            to: 0.2
            duration: 70
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: binLogo
            property: "opacity"
            to: 1
            duration: 70
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: binLogo
            property: "opacity"
            to: 0.2
            duration: 70
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: binLogo
            property: "opacity"
            to: 0.7
            duration: 70
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: connectionWidth
            property: "Layout.preferredWidth"
            to: 260
            duration: 250
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: connectionWidth
            property: "opacity"
            to: 0.2
            duration: 70
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: connectionWidth
            property: "opacity"
            to: 1
            duration: 70
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: connectionWidth
            property: "opacity"
            to: 0.2
            duration: 70
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: connectionWidth
            property: "opacity"
            to: 0.7
            duration: 70
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: contentWidth
            property: "Layout.preferredWidth"
            to: 250
            duration: 250
            easing.type: Easing.OutCubic
        }

    }

    SequentialAnimation {
        id: closeAnim

        onStopped: {
            BattState.hideBattPopup();
        }

        PropertyAnimation {
            target: contentWidth
            property: "Layout.preferredWidth"
            to: 0
            duration: 250
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: connectionWidth
            property: "opacity"
            to: 0.2
            duration: 70
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: connectionWidth
            property: "opacity"
            to: 1
            duration: 70
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: connectionWidth
            property: "opacity"
            to: 0.2
            duration: 70
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: connectionWidth
            property: "opacity"
            to: 0.7
            duration: 70
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: connectionWidth
            property: "Layout.preferredWidth"
            to: 0
            duration: 250
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: binLogo
            property: "opacity"
            to: 0.2
            duration: 70
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: binLogo
            property: "opacity"
            to: 1
            duration: 70
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: binLogo
            property: "opacity"
            to: 0.2
            duration: 70
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: binLogo
            property: "opacity"
            to: 0.7
            duration: 70
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: binLogo
            property: "height"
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

    Timer {
        // Auto Close
        interval: 5000
        repeat: false
        running: false //anyPanelActive
        onTriggered: {
            popUpOut.play();
            closeAnim.start();
        }
    }

    SoundEffect {
        id: popUpOut

        source: "../assets/fx/hover.wav"
        volume: 1
    }

    SoundEffect {
        id: popUpIn

        source: "../assets/fx/hover.wav"
        volume: 1
    }

    margins {
        bottom: 60
        right: 20
    }

    anchors {
        right: true
        bottom: true
    }

    RowLayout {
        id: mainRow

        spacing: 3
        anchors.top: parent.top
        anchors.right: parent.right
        anchors.bottomMargin: 0
        anchors.rightMargin: 0 + root.shakeOffset

        Rectangle {
            id: contentWrap

            Layout.alignment: Qt.AlignTop | Qt.AlignRight
            width: 265
            height: root.implicitHeight
            color: "transparent"

            ColumnLayout {
                spacing: 0
                anchors.fill: parent

                Rectangle {
                    id: connectionWidth

                    Layout.alignment: Qt.AlignTop | Qt.AlignRight
                    height: 10
                    Layout.preferredWidth: 0
                    clip: true
                    color: "transparent"

                    Orbitron {
                        text: "CONNECTION_D-BUS 1.001.1"
                        size: 5
                        color: Colors.redx70
                    }

                }

                RowLayout {
                    spacing: 0
                    Layout.fillWidth: true

                    Rectangle {
                        Layout.preferredWidth: 8
                        height: 170
                        color: "transparent"

                        WlogoutButtonBracket {
                            gradStart: Colors.redx30
                            gradEnd: Colors.redx30
                            strokeColor: Colors.redx80
                            strokeWidth: 1
                            boxWidth: parent.width
                            boxHeight: parent.height
                        }

                    }

                    Rectangle {
                        Layout.preferredWidth: 2
                        height: 170
                        color: "black"
                    }

                    Rectangle {
                        id: contentWidth

                        Layout.preferredWidth: 0
                        Layout.preferredHeight: 170
                        color: "transparent"
                        clip: true

                        Rectangle {
                            id: context

                            width: 255
                            height: 170
                            anchors.fill: parent
                            anchors.leftMargin: 1
                            anchors.topMargin: 1
                            color: "transparent"

                            RowLayout {
                                anchors.verticalCenter: parent.verticalCenter
                                spacing: 0

                                //content calender
                                DatePick {
                                    id: calendar

                                    width: 240
                                    height: 150
                                }

                            }

                            DiskPopUpCell {
                                boxWidth: context.width
                                boxHeight: context.height
                                borderWidth: 1
                            }

                        }

                    }

                    Rectangle {
                        Layout.preferredWidth: 2
                        height: 170
                        color: "transparent"

                        NetLeftBracket {
                            anchors.centerIn: parent
                            rotation: 180
                            boxWidth: parent.width
                            boxHeight: 35
                            bgColor: Colors.redx
                            borderColor: "transparent"
                            borderWidth: 0
                            cut: 3
                        }

                    }

                }

            }

        }

        Rectangle {
            width: 20
            height: root.implicitHeight
            color: "transparent"

            Rectangle {
                id: binLogo

                width: parent.width
                height: 0
                color: "transparent"
                Layout.alignment: Qt.AlignTop | Qt.AlignRight
                clip: true

                ColumnLayout {
                    spacing: 0

                    BinLinesState {
                        animate: anyPanelActive
                    }

                    Image {
                        width: 8
                        height: 8
                        source: "../assets/icons/disk-icon.png"
                        fillMode: Image.PreserveAspectFit
                    }

                }

            }

        }

    }

}
