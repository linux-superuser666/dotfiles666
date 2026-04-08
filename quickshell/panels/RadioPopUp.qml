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

    property bool anyPanelActive: RadioStationState.radioPopupVisible
    required property var screen
    property real shakeOffset: 0
    property bool animate: true

    visible: anyPanelActive
    screen: screen
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Top
    implicitWidth: 290
    implicitHeight: 80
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
            RadioStationState.hideRadioPopup();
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

    Playlist {
        id: playlist
    }

    Timer {
        // Auto Close
        interval: 5000
        repeat: false
        running: anyPanelActive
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
        left: 100
    }

    anchors {
        left: true
        bottom: true
    }

    RowLayout {
        id: mainRow

        spacing: 5
        anchors.top: parent.top
        anchors.right: parent.right
        anchors.bottomMargin: 0
        anchors.rightMargin: 0 + root.shakeOffset

        Rectangle {
            width: 20
            height: root.implicitHeight
            color: "transparent"

            Rectangle {
                id: binLogo

                width: parent.width
                height: 0
                color: "transparent"
                Layout.alignment: Qt.AlignTop | Qt.AlignLeft
                clip: true
                opacity: 1

                ColumnLayout {
                    spacing: 0

                    BinLinesState {
                        animate: anyPanelActive
                    }

                    Image {
                        width: 6
                        height: 6
                        source: "../assets/icons/origin-dbus-icon.png"
                        fillMode: Image.PreserveAspectFit
                    }

                }

            }

        }

        Rectangle {
            id: contentWrap

            Layout.alignment: Qt.AlignTop | Qt.AlignLeft
            width: 265
            height: root.implicitHeight
            color: "transparent"

            ColumnLayout {
                spacing: 0
                anchors.fill: parent

                Rectangle {
                    id: connectionWidth

                    Layout.alignment: Qt.AlignTop | Qt.AlignLeft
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
                        height: 70
                        color: "transparent"

                        WlogoutButtonBracket {
                            gradStart: Colors.redx30
                            gradEnd: Colors.redx30
                            strokeColor: Colors.redx80
                            strokeWidth: 1
                            boxWidth: parent.Layout.preferredWidth
                            boxHeight: parent.height
                        }

                    }

                    Rectangle {
                        Layout.preferredWidth: 2
                        height: 70
                        color: "black"
                    }

                    Rectangle {
                        id: contentWidth

                        Layout.preferredWidth: 0
                        Layout.preferredHeight: 70
                        color: "transparent"
                        clip: true

                        Rectangle {
                            id: context

                            width: 255
                            height: 70
                            anchors.fill: parent
                            anchors.leftMargin: 1
                            anchors.topMargin: 1
                            color: "transparent"

                            RowLayout {
                                anchors.verticalCenter: parent.verticalCenter
                                spacing: 0
                                anchors.left: parent.left
                                anchors.leftMargin: 4

                                Rectangle {
                                    Layout.preferredWidth: 60
                                    Layout.preferredHeight: 60
                                    color: "transparent"

                                    RadioCoverCell {
                                        boxWidth: 60
                                        boxHeight: 60
                                        bgColor: Colors.blackx80
                                        borderColor: Colors.redx40
                                        borderWidth: 1
                                        z: 1
                                    }

                                    RadioCoverFg {
                                        z: 3
                                        opacity: 0.2
                                        fgHeight: 50
                                        fgWidth: 50
                                    }

                                    Image {
                                        id: cover

                                        z: 2
                                        opacity: 0.7
                                        anchors.centerIn: parent
                                        width: 50
                                        height: 50
                                        cache: false
                                        source: MusicPlayerProvider.thumbnail
                                        fillMode: Image.PreserveAspectFit
                                    }

                                    ColumnLayout {
                                        z: 3
                                        spacing: 0

                                        Item {
                                            height: 45
                                        }

                                        SysImgText {
                                            size: 3
                                            pl: 0
                                            space: -1
                                        }

                                    }

                                }

                                Rectangle {
                                    id: textArea

                                    color: "transparent"
                                    Layout.preferredWidth: 185
                                    Layout.preferredHeight: 60

                                    ColumnLayout {
                                        spacing: 2
                                        anchors.left: parent.left
                                        anchors.leftMargin: 4

                                        // TITLE
                                        Item {
                                            id: titleBox

                                            width: 180
                                            height: 18
                                            clip: true

                                            Text {
                                                id: titleText

                                                font.pixelSize: Texts.sm
                                                font.family: "Rajdhani"
                                                font.bold: true
                                                color: Colors.redx
                                                text: MusicPlayerProvider.title.toUpperCase()
                                                x: 0
                                            }

                                            NumberAnimation {
                                                id: titleAnim

                                                target: titleText
                                                property: "x"
                                                running: titleText.width > titleBox.width
                                                loops: Animation.Infinite
                                                from: 0
                                                to: -(titleText.width - titleBox.width)
                                                duration: 6000
                                                easing.type: Easing.Linear
                                            }

                                        }

                                        // ARTIST
                                        Item {
                                            id: artistBox

                                            width: 180
                                            height: 18
                                            clip: true

                                            Text {
                                                id: artistText

                                                font.pixelSize: Texts.sm
                                                font.family: "Rajdhani"
                                                font.bold: true
                                                color: Colors.redx
                                                text: MusicPlayerProvider.artist.toUpperCase()
                                                x: 0
                                            }

                                            NumberAnimation {
                                                id: artistAnim

                                                target: artistText
                                                property: "x"
                                                running: artistText.width > artistBox.width
                                                loops: Animation.Infinite
                                                from: 0
                                                to: -(artistText.width - artistBox.width)
                                                duration: 6000
                                                easing.type: Easing.Linear
                                            }

                                        }

                                    }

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
                        height: 70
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

    }

}
