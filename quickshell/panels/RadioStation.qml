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
import qs.components.fills
import qs.components.icons
import qs.components.presets
import qs.components.sliders
import qs.components.styles
import qs.components.texts
import qs.components.toggles
import qs.scripts
import qs.services
import qs.states

PanelWindow {
    id: root

    property bool anyPanelActive: RadioStationState.radioStationActive
    required property var screen
    property real panelWidth: 400
    property real panelHeight: 520
    property bool keyboardActive: false
    property bool keyboardMode: false
    property int currentIndex: 0

    function moveUp() {
        currentIndex = Math.max(0, currentIndex - 1);
        playlistView.currentIndex = currentIndex;
        playlistView.positionViewAtIndex(currentIndex, ListView.Contain);
    }

    function moveDown() {
        currentIndex = Math.min(playlist.model.count - 1, currentIndex + 1);
        playlistView.currentIndex = currentIndex;
        playlistView.positionViewAtIndex(currentIndex, ListView.Contain);
    }

    function playCurrent() {
        if (playlist.model.count === 0)
            return ;

        playlist.play(playlist.model.get(currentIndex).position);
    }

    WlrLayershell.keyboardFocus: anyPanelActive
    screen: screen
    visible: anyPanelActive
    color: Colors.blackx70
    WlrLayershell.layer: WlrLayer.Top
    implicitWidth: 1366
    implicitHeight: 768
    onAnyPanelActiveChanged: {
        if (anyPanelActive)
            contentOpenAnim.start();
        else
            contentCloseAnim.start();
    }

    Volume {
        id: masterVolume
    }

    SequentialAnimation {
        id: contentOpenAnim

        PropertyAnimation {
            target: rootContent
            property: "width"
            to: root.panelWidth
            duration: 250
            easing.type: Easing.OutCubic
        }

    }

    SequentialAnimation {
        id: contentCloseAnim

        onStopped: {
            RadioStationState.closeRadioStation();
        }

        PropertyAnimation {
            target: rootContent
            property: "width"
            to: 0
            duration: 250
            easing.type: Easing.InCubic
        }

    }

    SoundEffect {
        id: hoverSound

        source: "../assets/fx/hover.wav"
    }

    Playlist {
        id: playlist
    }

    IpcHandler {
        function toggle() {
            RadioStationState.toggleRadioStation();
        }

        target: "radiostation"
    }

    FocusScope {
        Keys.onPressed: (event) => {
            if (!anyPanelActive)
                return ;

            if (event.key === Qt.Key_Escape && !contentCloseAnim.running) {
                contentCloseAnim.start();
                event.accepted = true;
            }
            keyboardActive = true;
            switch (event.key) {
            case Qt.Key_Plus:
            case Qt.Key_Equal:
                masterVolume.up();
                event.accepted = true;
                break;
            case Qt.Key_Minus:
                masterVolume.down();
                event.accepted = true;
                break;
            case Qt.Key_F:
                playlist.stop();
                event.accepted = true;
                break;
            case Qt.Key_C:
                RadioStationState.closeRadioStation();
                event.accepted = true;
                break;
            case Qt.Key_Up:
                root.moveUp();
                hoverSound.play();
                event.accepted = true;
                break;
            case Qt.Key_Down:
                root.moveDown();
                hoverSound.play();
                event.accepted = true;
                break;
            case Qt.Key_Return:
            case Qt.Key_Enter:
                root.playCurrent();
                event.accepted = true;
                break;
            }
        }
        focus: true
        anchors.fill: parent

        RowLayout {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter
            spacing: 0
            anchors.centerIn: parent

            Rectangle {
                clip: true
                width: root.panelWidth
                height: root.panelHeight
                color: "transparent"

                Rectangle {
                    //content
                    id: rootContent

                    clip: true
                    width: 0
                    height: root.panelHeight
                    color: "transparent"

                    ColumnLayout {
                        anchors.fill: parent
                        spacing: 1

                        Rectangle {
                            width: 400
                            height: 10
                            color: "transparent"

                            RowLayout {
                                Layout.alignment: Qt.AlignTop
                                Layout.fillWidth: true
                                spacing: 0

                                Rajdhani {
                                    size: 8
                                    text: "TRN_TCLAS_800095"
                                }

                                Rectangle {
                                    width: 255
                                }

                                Rajdhani {
                                    size: 8
                                    text: "RADIOSTATION DATABASE"
                                }

                            }

                        }

                        Rectangle {
                            width: root.panelWidth
                            height: 25
                            color: "transparent"

                            RowLayout {
                                spacing: 2
                                Layout.alignment: Qt.AlignTop
                                Layout.fillWidth: true
                                Layout.preferredHeight: 32

                                RadioHeadBracket {
                                }

                                Rectangle {
                                    Layout.fillWidth: true
                                    height: 25
                                    color: "transparent"
                                    Layout.alignment: Qt.AlignCenter

                                    RadioHeadPlate {
                                        boxWidth: 388
                                        boxHeight: parent.height
                                        bgColor: Colors.blackx10
                                        borderColor: Colors.redx40
                                        borderWidth: 1
                                    }

                                    Text {
                                        Layout.alignment: Qt.AlignCenter
                                        font.pixelSize: 16
                                        anchors.left: parent.left
                                        font.family: "Rajdhani"
                                        font.bold: true
                                        color: Colors.greyx
                                        text: "RADIOSTATION"

                                        anchors {
                                            left: parent.left
                                            verticalCenter: parent.verticalCenter
                                            leftMargin: 5
                                        }

                                    }

                                }

                            }

                        }

                        RowLayout {
                            spacing: 0
                            Layout.alignment: Qt.AlignBottom
                            Layout.fillWidth: true

                            Rectangle {
                                width: 170
                                color: "transparent"
                                height: 6
                            }

                            Rajdhani {
                                size: Texts.xxs
                                color: Colors.redx40
                                fontWeight: "bold"
                                text: "NOW PLAYING"
                            }

                        }

                        RowLayout {
                            Layout.alignment: Qt.AlignTop
                            Layout.fillWidth: true
                            Layout.preferredHeight: 155
                            spacing: 3

                            Rectangle {
                                color: "transparent"
                                height: 155
                                width: 163

                                RowLayout {
                                    spacing: 2

                                    RadioCoverBracket {
                                    }

                                    Rectangle {
                                        height: 152
                                        width: 150
                                        color: "transparent"

                                        RadioCoverCell {
                                            boxWidth: parent.width
                                            boxHeight: parent.height
                                            bgColor: Colors.blackx30
                                            borderColor: Colors.redx40
                                            borderWidth: 1
                                            z: 1
                                        }

                                        RadioCoverFg {
                                            z: 3
                                            opacity: 0.7
                                        }

                                        Image {
                                            id: cover

                                            z: 2
                                            opacity: 0.7
                                            anchors.centerIn: parent
                                            width: 130
                                            height: 130
                                            cache: false
                                            source: playlist.coverPath
                                            fillMode: Image.PreserveAspectFit
                                        }

                                        ColumnLayout {
                                            z: 3
                                            spacing: 0

                                            Item {
                                                height: 120
                                            }

                                            SysImgText {
                                                size: 7
                                                pl: 6
                                            }

                                        }

                                    }

                                }

                            }

                            Rectangle {
                                height: 152
                                Layout.fillWidth: true
                                color: "transparent"

                                ColumnLayout {
                                    spacing: 1

                                    BorderXRed40 {
                                        lineWidth: 220
                                    }

                                    Rectangle {
                                        Layout.fillWidth: true
                                        height: 130
                                        color: "transparent"

                                        ColumnLayout {
                                            spacing: 5

                                            Text {
                                                font.pixelSize: 18
                                                font.family: "Rajdhani"
                                                font.bold: true
                                                color: Colors.redx
                                                text: playlist.songTitle.toUpperCase()
                                            }

                                            Text {
                                                font.pixelSize: 18
                                                font.family: "Rajdhani"
                                                font.bold: true
                                                color: Colors.redx
                                                text: playlist.songArtist.toUpperCase()
                                            }

                                        }

                                    }

                                    Rectangle {
                                        Layout.fillWidth: true
                                        height: 20
                                        color: "transparent"

                                        RowLayout {
                                            spacing: 1

                                            Rectangle {
                                                width: volText.implicitWidth
                                                height: 20
                                                color: "transparent"

                                                Text {
                                                    id: volText

                                                    font.pixelSize: 14
                                                    font.family: "Rajdhani"
                                                    font.bold: true
                                                    color: Colors.redx
                                                    text: "VOLUME"
                                                }

                                            }

                                            Rectangle {
                                                Layout.fillWidth: true
                                                height: 20
                                                color: "transparent"

                                                RowLayout {
                                                    spacing: 5

                                                    Item {
                                                        width: 80
                                                    }

                                                    Rectangle {
                                                        width: 15
                                                        height: 20
                                                        color: "transparent"

                                                        Text {
                                                            font.pixelSize: 14
                                                            font.family: "Rajdhani"
                                                            color: Colors.greyx
                                                            text: ""
                                                        }

                                                        MouseArea {
                                                            anchors.fill: parent
                                                            cursorShape: Qt.PointingHandCursor
                                                            onClicked: masterVolume.down()
                                                        }

                                                    }

                                                    Rectangle {
                                                        width: 35
                                                        height: 20
                                                        color: "transparent"

                                                        Text {
                                                            id: volDigi

                                                            anchors.centerIn: parent
                                                            font.pixelSize: 16
                                                            font.family: "Rajdhani"
                                                            font.weight: Font.DemiBold
                                                            color: Colors.greyx
                                                            text: masterVolume.level + "%"
                                                        }

                                                    }

                                                    Rectangle {
                                                        width: 15
                                                        height: 20
                                                        color: "transparent"

                                                        Text {
                                                            font.pixelSize: 14
                                                            font.family: "Rajdhani"
                                                            color: Colors.greyx
                                                            text: ""
                                                        }

                                                        MouseArea {
                                                            anchors.fill: parent
                                                            cursorShape: Qt.PointingHandCursor
                                                            onClicked: masterVolume.up()
                                                        }

                                                    }

                                                }

                                            }

                                        }

                                    }

                                    BorderXRed40 {
                                        lineWidth: 220
                                    }

                                }

                            }

                        }

                        RowLayout {
                            spacing: 5
                            Layout.alignment: Qt.AlignTop
                            Layout.fillWidth: true
                            Layout.preferredHeight: 270
                            Layout.preferredWidth: 200

                            Rectangle {
                                width: 5
                            }

                            Rectangle {
                                // ------- PLAYLIST
                                Layout.fillWidth: true
                                Layout.preferredHeight: 270
                                color: "transparent"

                                ListView {
                                    id: playlistView

                                    leftMargin: 2
                                    rightMargin: 10
                                    topMargin: 5
                                    bottomMargin: 5
                                    clip: true
                                    anchors.fill: parent
                                    model: playlist.model
                                    currentIndex: root.currentIndex
                                    spacing: 10

                                    delegate: Rectangle {
                                        property bool hovered: false
                                        property bool isPlaying: position === playlist.currentPos
                                        property bool isSelected: index === root.currentIndex
                                        property bool highlighted: isPlaying || isSelected || (!root.keyboardMode && hovered)

                                        width: 380
                                        height: 28
                                        color: "transparent"

                                        RadioButton {
                                            id: buttonRadio

                                            btnWidth: parent.width - 3
                                            btnHeight: parent.height
                                            btnBg: Colors.greyx30
                                            btnBorderColor: Colors.greyx
                                            btnBorderWidth: 1
                                            visible: highlighted
                                            opacity: hovered ? 1 : 0.85
                                        }

                                        RowLayout {
                                            anchors.verticalCenter: parent.verticalCenter
                                            spacing: 5

                                            Rectangle {
                                                width: 1
                                            }

                                            Rectangle {
                                                id: idleSongIcon

                                                visible: !highlighted
                                                opacity: hovered ? 1 : 0.75
                                                height: 26
                                                color: "transparent"
                                                width: 10

                                                ColumnLayout {
                                                    anchors.horizontalCenter: parent.horizontalCenter
                                                    anchors.verticalCenter: parent.verticalCenter
                                                    spacing: -1

                                                    Text {
                                                        text: "   56414565"
                                                        font.family: "Rajdhani"
                                                        Layout.alignment: Qt.AlignHCenter
                                                        font.weight: Font.DemiBold
                                                        font.pixelSize: 3
                                                        color: "white"
                                                    }

                                                    Text {
                                                        text: "   56414554454456"
                                                        font.family: "Rajdhani"
                                                        Layout.alignment: Qt.AlignHCenter
                                                        font.weight: Font.DemiBold
                                                        font.pixelSize: 2
                                                        color: "white"
                                                    }

                                                    Text {
                                                        text: "   5641456"
                                                        font.family: "Rajdhani"
                                                        Layout.alignment: Qt.AlignHCenter
                                                        font.weight: Font.DemiBold
                                                        font.pixelSize: 4
                                                        color: "white"
                                                    }

                                                    Text {
                                                        text: "   564145544544"
                                                        font.family: "Rajdhani"
                                                        Layout.alignment: Qt.AlignHCenter
                                                        font.weight: Font.DemiBold
                                                        font.pixelSize: 2
                                                        color: "white"
                                                    }

                                                }

                                            }

                                            HoverSongIcon {
                                                visible: highlighted
                                                opacity: hovered ? 1 : 0.75
                                            }

                                            Rectangle {
                                                width: 5
                                            }

                                            Text {
                                                text: title.toUpperCase()
                                                Layout.fillWidth: true
                                                font.family: "Rajdhani"
                                                font.weight: Font.DemiBold
                                                font.pixelSize: 18
                                                color: "white"
                                                Layout.alignment: Qt.AlignLeft | Qt.AlignTop
                                            }

                                        }

                                        MouseArea {
                                            anchors.fill: parent
                                            hoverEnabled: true
                                            cursorShape: Qt.PointingHandCursor
                                            onEntered: {
                                                root.keyboardMode = false;
                                                hoverSound.play();
                                                hovered = true;
                                                root.currentIndex = index;
                                            }
                                            onExited: hovered = false
                                            onClicked: {
                                                playlist.play(position);
                                            }
                                        }

                                    }

                                }

                            }

                            Rectangle {
                                id: scrollbar

                                width: 3
                                height: playlistView.height
                                color: Colors.blackx
                                radius: 2
                                visible: playlistView.contentHeight > playlistView.height

                                Rectangle {
                                    id: thumb

                                    width: parent.width
                                    radius: 2
                                    color: Colors.redx
                                    height: Math.max(parent.height * playlistView.visibleArea.heightRatio, 20)
                                    y: parent.height * playlistView.visibleArea.yPosition
                                }

                            }

                        }

                        BorderXRed40 {
                            lineWidth: root.implicitWidth
                        }

                        Rectangle {
                            width: 395
                            height: 30
                            color: "transparent"
                            Layout.alignment: Qt.AlignTop

                            RowLayout {
                                anchors.top: parent.top
                                anchors.topMargin: 2
                                spacing: 10
                                Layout.preferredHeight: 20
                                Layout.preferredWidth: 380

                                ProtocolIcon {
                                    iconSize: 90
                                }

                                Rectangle {
                                    width: 160
                                    height: 20
                                    color: "transparent"
                                }

                                PanelActionOutLabel {
                                    Layout.alignment: Qt.AlignTop
                                    keyText: "F"
                                    labelText: "stop"
                                }

                                PanelActionOutLabel {
                                    Layout.alignment: Qt.AlignTop
                                    keyText: "C"
                                    labelText: "CLose"
                                }

                            }

                        }

                    }

                }

            }

        }

    }

}
