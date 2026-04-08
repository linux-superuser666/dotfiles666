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
import qs.components.borders
import qs.components.buttons
import qs.components.fills
import qs.components.icons
import qs.components.styles
import qs.components.texts
import qs.scripts
import qs.states

PanelWindow {
    id: root

    property string query: ""
    property bool keyboardPressed: false
    property bool mousePressed: false
    property bool anyPanelActive: LauncherState.launcherActive
    required property var screen
    property real binHeight: 0
    property real shakeOffset: 0
    property real connectionWidth: 0
    property real contentWidth: 0
    property var binFrames: ["10010", "10100", "10001", "01010", "10100"]
    property int binIndex: 0
    property bool animate: true

    signal requestClose()

    function launchSelected() {
        if (list.currentItem && list.currentItem.modelData) {
            keyboardPressed = true;
            list.currentItem.modelData.execute();
            Qt.callLater(() => {
                return keyboardPressed = false;
            });
            requestClose();
        }
    }

    function resetSearch() {
        input.text = "";
        query = "";
        list.currentIndex = -1;
    }

    onRequestClose: {
        input.focus = false;
        LauncherState.closeLauncher();
    }
    visible: anyPanelActive || openAnim.running || closeAnim.running
    WlrLayershell.keyboardFocus: anyPanelActive
    screen: screen
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Top
    implicitWidth: 400
    implicitHeight: 768
    onAnyPanelActiveChanged: {
        if (anyPanelActive) {
            binHeight = 0;
            connectionWidth = 0;
            contentWidth = 0;
            launchIns.play();
            openAnim.start();
            Qt.callLater(() => {
                if (input)
                    input.forceActiveFocus();

            });
        } else {
            launchOut.play();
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
            to: 400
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
        id: hoverSound

        source: "../assets/fx/hover.wav"
    }

    SoundEffect {
        id: launchOut

        source: "../assets/fx/hover.wav"
        volume: 0.8
    }

    SoundEffect {
        id: launchIns

        source: "../assets/fx/hover.wav"
        volume: 0.8
    }

    anchors {
        left: true
        top: true
    }

    IpcHandler {
        function toggle() {
            LauncherState.toggleLauncher();
        }

        target: "launcher"
    }

    FocusScope {
        id: rootFocus

        anchors.fill: parent
        focus: true
        Keys.onPressed: (event) => {
            if (!anyPanelActive)
                return ;

            // ⬆️⬇️ → ke ListView
            if (event.key === Qt.Key_Up || event.key === Qt.Key_Down) {
                Qt.callLater(() => {
                    return list.forceActiveFocus();
                });
                if (event.key === Qt.Key_Up)
                    list.currentIndex = Math.max(0, list.currentIndex - 1);
                else
                    list.currentIndex = Math.min(list.count - 1, list.currentIndex + 1);
                event.accepted = true;
                return ;
            }
            if (event.key === Qt.Key_Escape) {
                LauncherState.closeLauncher();
                event.accepted = true;
                return ;
            }
            if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
                launchSelected();
                resetSearch();
                event.accepted = true;
                return ;
            }
            if (event.text && event.text.length > 0) {
                Qt.callLater(() => {
                    return input.forceActiveFocus();
                });
                event.accepted = false;
                return ;
            }
        }

        RowLayout {
            id: mainRow

            anchors.top: parent.top
            anchors.left: parent.left
            anchors.topMargin: 70
            anchors.leftMargin: 20 + root.shakeOffset

            ColumnLayout {
                Layout.preferredWidth: 30
                Layout.alignment: Qt.AlignTop

                Rectangle {
                    width: 30
                    height: root.binHeight
                    clip: true
                    color: "transparent"

                    ColumnLayout {
                        spacing: 2

                        BinLinesState {
                            animate: anyPanelActive
                        }

                        RoundIcon {
                        }

                    }

                }

            }

            Rectangle {
                width: 400
                height: 250
                color: "transparent"

                ColumnLayout {
                    spacing: 3

                    Rectangle {
                        height: 10
                        width: root.connectionWidth
                        clip: true
                        color: "transparent"

                        Orbitron {
                            id: launch

                            text: "CONNECTION_D-BUS 1.001.1"
                            size: 5
                            color: Colors.yellow_goldx70
                            layer.enabled: true
                            layer.smooth: true

                            layer.effect: DropShadow {
                                samples: 17
                                source: launch
                                horizontalOffset: 0
                                verticalOffset: 0
                                radius: 10
                                color: Colors.yellow_goldx
                            }

                        }

                    }

                    Rectangle {
                        // content
                        height: 353
                        width: root.contentWidth
                        clip: true
                        color: "transparent"

                        ColumnLayout {
                            spacing: 3

                            Rectangle {
                                id: inputmain

                                height: 35
                                width: 300
                                color: Colors.blackx
                                border.width: 1
                                border.color: Colors.redx40
                                layer.enabled: true
                                layer.smooth: true

                                RowLayout {
                                    Layout.fillWidth: true

                                    Rajdhani {
                                        id: sequence

                                        text: "  SEQUENCE:"
                                        size: 14
                                        pt: 8
                                        uppercase: true
                                        fontWeight: "semibold"
                                        layer.enabled: true
                                        layer.smooth: true

                                        layer.effect: DropShadow {
                                            samples: 17
                                            source: sequence
                                            horizontalOffset: 0
                                            verticalOffset: 0
                                            radius: 6
                                            color: Colors.redx
                                        }

                                    }

                                    TextField {
                                        id: input

                                        Layout.fillWidth: true
                                        placeholderText: "........."
                                        font.family: "Rajdhani"
                                        font.pixelSize: 12
                                        font.weight: Font.DemiBold
                                        color: "white"
                                        onTextChanged: {
                                            const upper = text.toUpperCase();
                                            if (text !== upper)
                                                text = upper;

                                            root.query = text;
                                            list.currentIndex = filtered.values.length > 0 ? 0 : -1;
                                        }

                                        background: Rectangle {
                                            color: Colors.blackx80
                                            Layout.fillWidth: true
                                        }

                                    }

                                }

                                layer.effect: DropShadow {
                                    samples: 17
                                    source: inputmain
                                    horizontalOffset: 0
                                    verticalOffset: 0
                                    radius: 10
                                    color: Colors.redx70
                                }

                            }

                            LauncherFilter {
                                id: filtered

                                query: root.query
                            }

                            ListView {
                                id: list

                                width: 300
                                height: 280
                                model: filtered.values
                                clip: true
                                focus: false
                                keyNavigationWraps: true
                                currentIndex: filtered.values.length > 0 ? 0 : -1
                                highlightFollowsCurrentItem: true
                                highlightMoveDuration: 0

                                highlight: Item {
                                    id: pkgHgh

                                    width: list.width
                                    height: 47
                                    z: 10
                                    visible: list.currentItem !== null

                                    AppButton {
                                        appName: (list.currentItem && list.currentItem.modelData && list.currentItem.modelData.name) ? list.currentItem.modelData.name.toUpperCase() : ""
                                        appNameColor: Colors.greyx
                                        appNameWeight: "bold"
                                        appType: (list.currentItem && list.currentItem.modelData && list.currentItem.modelData.categories && list.currentItem.modelData.categories.length > 0) ? list.currentItem.modelData.categories[0] : ""
                                        appCategory: (list.currentItem && list.currentItem.modelData && list.currentItem.modelData.comment && list.currentItem.modelData.comment.length > 0) ? list.currentItem.modelData.comment : ""
                                        appStatus: "SELECT"
                                        appDetailFillColor: Colors.redx40
                                        appDetailStrokeColor: Colors.redx40
                                        appDetailBracketFillColor: Colors.redx40
                                        appDetailBracketStrokeColor: Colors.redx40
                                        appIndicatorStatus: "!"
                                        appIndicatorBgColor: Colors.yellow_goldx
                                        appIndicatorBorderColor: Colors.orangex
                                        buttonWidth: 298
                                        buttonHeight: 47
                                    }

                                }

                                delegate: Item {
                                    id: pkgButton

                                    required property var modelData
                                    required property int index

                                    width: list.width
                                    height: 47

                                    MouseArea {
                                        anchors.fill: parent
                                        hoverEnabled: true
                                        onEntered: {
                                            hoverSound.play();
                                            list.currentIndex = index;
                                        }
                                        onPressed: root.mousePressed = true
                                        onReleased: root.mousePressed = false
                                        onClicked: list.currentIndex = index
                                        onDoubleClicked: root.launchSelected()
                                    }

                                    AppButton {
                                        visible: !ListView.isCurrentItem
                                        appName: modelData.name.toUpperCase()
                                        appNameColor: Colors.greyx
                                        appNameWeight: "medium"
                                        appType: (modelData.categories && modelData.categories.length > 0) ? modelData.categories[0] : ""
                                        appCategory: modelData.comment && modelData.comment.length > 0 ? modelData.comment : ""
                                        appStatus: "IDLE"
                                        appDetailFillColor: Colors.blackx80
                                        appDetailStrokeColor: Colors.redx40
                                        appDetailBracketFillColor: Colors.blackx80
                                        appDetailBracketStrokeColor: Colors.redx40
                                        appIndicatorStatus: "!"
                                        appIndicatorStatusColor: "transparent"
                                        appIndicatorBgColor: Colors.blackx80
                                        appIndicatorBorderColor: Colors.redx40
                                        buttonWidth: 298
                                        buttonHeight: 47
                                    }

                                }

                            }

                            BorderXRed40 {
                                lineWidth: 298
                            }

                            Rectangle {
                                Layout.preferredHeight: 25
                                Layout.preferredWidth: 380
                                Layout.alignment: Qt.AlignTop
                                color: "transparent"

                                RowLayout {
                                    spacing: 5

                                    SysImgText {
                                        size: 6
                                    }

                                    Rectangle {
                                        width: 50
                                    }

                                    PanelActionOutLabel {
                                        keyFontSize: 12
                                        labelFontSize: 12
                                        keyText: "󰌑"
                                        labelText: "LAUNCH"
                                    }

                                    PanelActionOutLabel {
                                        keyFontSize: 12
                                        labelFontSize: 12
                                        keyText: "ESC"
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

}
