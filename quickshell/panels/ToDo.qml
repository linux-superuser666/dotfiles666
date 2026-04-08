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
    property bool panelActive: ToDoState.toDoActive
    required property var screen
    property real panelWidth: 240
    property real panelHeight: 300
    property real shakeOffset: 0
    property real connectionWidth: 0
    property real contentWidth: 0
    property real binHeight: 0
    property var binFrames: ["10010", "10100", "10001", "01010", "10100"]
    property int binIndex: 0
    property bool animate: true

    WlrLayershell.keyboardFocus: panelActive
    visible: panelActive
    screen: screen
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Top
    implicitWidth: root.panelWidth
    implicitHeight: root.panelHeight
    onPanelActiveChanged: {
        if (panelActive) {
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
            5;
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

    IpcHandler {
        function toggle() {
            ToDoState.toggleToDo();
        }

        target: "todo"
    }

    margins {
        top: 255
        right: 25
    }

    anchors {
        right: true
        top: true
    }

    FocusScope {
        anchors.fill: parent
        focus: true
        Keys.onPressed: (event) => {
            if (!panelActive)
                return ;

            if (event.key === Qt.Key_Escape) {
                ToDoState.closeToDo();
                event.accepted = true;
            }
        }

        RowLayout {
            id: mainRow

            anchors.fill: parent
            anchors.bottomMargin: 0
            anchors.rightMargin: 0 + root.shakeOffset
            spacing: 1

            Rectangle {
                //wrapper
                Layout.preferredWidth: 219
                Layout.fillHeight: true
                color: "transparent"
                Layout.alignment: Qt.AlignLeft

                ColumnLayout {
                    spacing: 5
                    anchors.fill: parent

                    Orbitron {
                        Layout.alignment: Qt.AlignRight
                        text: "CONNECTION database 1.001.1"
                        size: 5
                        fontWeight: "bold"
                        uppercase: true
                        color: Colors.yellow_goldx70
                    }

                    Rectangle {
                        id: mainContents

                        // content
                        Layout.fillHeight: true
                        Layout.fillWidth: true
                        color: "transparent"
                        Layout.alignment: Qt.AlignLeft
                        clip: true

                        ListModel {
                            id: todoModel
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            //anchors.verticalCenter: parent.verticalCenter
                            spacing: 6

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 10
                                Layout.alignment: Qt.AlignLeft

                                TextField {
                                    id: todoInput

                                    Layout.fillWidth: true
                                    placeholderText: "Add new task..."
                                    font.family: "Rajdhani"
                                    font.pixelSize: 14
                                    color: Colors.yellow_goldx
                                    placeholderTextColor: Colors.yellow_goldx40
                                    padding: 8
                                    focus: true
                                    selectionColor: Colors.yellow_goldx40
                                    selectedTextColor: Colors.blackx
                                    onAccepted: {
                                        if (text !== "") {
                                            todoModel.append({
                                                "task": text,
                                                "done": false
                                            });
                                            text = "";
                                        }
                                    }

                                    background: Rectangle {
                                        border.width: 1
                                        height: 1
                                        anchors.bottom: parent.bottom
                                        border.color: todoInput.activeFocus ? Colors.redx80 : Colors.redx40
                                        color: "transparent"

                                        Behavior on border.color {
                                            ColorAnimation {
                                                duration: 120
                                            }

                                        }

                                    }

                                    cursorDelegate: Rectangle {
                                        width: 1
                                        color: Colors.yellow_goldx
                                    }

                                }

                                Rectangle {
                                    id: inpBUtt

                                    width: 40
                                    height: 20
                                    color: "transparent"

                                    SmallButtonCell {
                                        width: inpBUtt.width
                                        height: inpBUtt.height
                                        bgColor: Colors.redx10
                                        borderColor: Colors.redx70
                                        borderWidth: 1
                                    }

                                    Rajdhani {
                                        text: "+ Add"
                                        anchors.centerIn: parent
                                        fontWeight: "semibold"
                                    }

                                    MouseArea {
                                        anchors.fill: parent
                                        cursorShape: Qt.PointingHandCursor
                                        onClicked: {
                                            if (todoInput.text !== "") {
                                                todoModel.append({
                                                    "task": todoInput.text,
                                                    "done": false
                                                });
                                                todoInput.text = "";
                                            }
                                        }
                                    }

                                }

                            }

                            BorderXRed40 {
                                lineWidth: mainContents.width
                            }

                            ListView {
                                Layout.fillWidth: true
                                Layout.preferredHeight: 200
                                model: todoModel
                                spacing: 6
                                clip: true

                                delegate: Rectangle {
                                    width: parent.width
                                    height: 40
                                    color: "transparent"
                                    layer.enabled: true
                                    layer.smooth: true

                                    RowLayout {
                                        anchors.fill: parent
                                        anchors.margins: 6
                                        spacing: 10

                                        Rectangle {
                                            id: appIndicator

                                            width: 15
                                            height: 15
                                            color: "transparent"

                                            AppIndicator {
                                                boxWidth: 11
                                                boxHeight: 11
                                                anchors.centerIn: parent
                                                bgColor: done ? Colors.blackx : Colors.yellow_goldx
                                            }

                                            AppIndicator {
                                                boxWidth: 14
                                                boxHeight: 14
                                                anchors.centerIn: parent
                                                borderColor: done ? Colors.redx : Colors.yellow_goldx
                                                borderWidth: 1
                                            }

                                            Rajdhani {
                                                anchors.centerIn: parent
                                                size: Texts.xs
                                                fontWeight: "bold"
                                                color: Colors.blackx
                                                text: "!"
                                            }

                                            MouseArea {
                                                anchors.fill: parent
                                                acceptedButtons: Qt.LeftButton | Qt.RightButton
                                                cursorShape: Qt.PointingHandCursor
                                                onPressed: (mouse) => {
                                                    // LEFT CLICK → toggle done
                                                    if (mouse.button === Qt.LeftButton)
                                                        todoModel.setProperty(index, "done", !done);

                                                    // RIGHT CLICK → reset to not done
                                                    if (mouse.button === Qt.RightButton)
                                                        todoModel.setProperty(index, "done", false);

                                                }
                                            }

                                            layer.effect: DropShadow {
                                                source: appIndicator
                                                horizontalOffset: 0
                                                verticalOffset: 0
                                                samples: 10
                                                radius: 10
                                                color: Colors.blackx80
                                            }

                                        }

                                        Text {
                                            id: taskx

                                            text: task
                                            Layout.fillWidth: true
                                            color: done ? Colors.yellow_goldx40 : Colors.yellow_goldx
                                            font.weight: Font.Medium
                                            font.pixelSize: 14
                                            font.family: "Rajdhani"
                                            wrapMode: Text.WordWrap
                                            font.strikeout: done

                                            layer.effect: DropShadow {
                                                source: taskx
                                                horizontalOffset: 0
                                                verticalOffset: 0
                                                samples: 10
                                                radius: 10
                                                color: Colors.blackx80
                                            }

                                        }

                                        Rectangle {
                                            id: remTask

                                            width: 40
                                            height: 20
                                            color: "transparent"

                                            SmallButtonCell {
                                                width: remTask.width
                                                height: remTask.height
                                                bgColor: Colors.redx10
                                                borderColor: Colors.redx70
                                                borderWidth: 1
                                            }

                                            Rajdhani {
                                                text: "- Rmv"
                                                anchors.centerIn: parent
                                                fontWeight: "semibold"
                                            }

                                            MouseArea {
                                                anchors.fill: parent
                                                cursorShape: Qt.PointingHandCursor
                                                onClicked: {
                                                    todoModel.remove(index);
                                                }
                                            }

                                            layer.effect: DropShadow {
                                                source: remTask
                                                horizontalOffset: 0
                                                verticalOffset: 0
                                                samples: 10
                                                radius: 10
                                                color: Colors.blackx80
                                            }

                                        }

                                    }

                                }

                            }

                        }

                    }

                }

            }

            Rectangle {
                Layout.alignment: Qt.AlignTop
                width: 20
                height: 100
                color: "transparent"

                ColumnLayout {
                    spacing: 0

                    Rectangle {
                        width: 30
                        Layout.alignment: Qt.AlignTop
                        height: root.binHeight
                        clip: true
                        color: "transparent"

                        Rectangle {
                            width: 30
                            Layout.alignment: Qt.AlignTop
                            height: 100
                            color: "transparent"

                            ColumnLayout {
                                spacing: 4

                                BinLinesState {
                                    animate: panelActive
                                }

                                RoundIcon {
                                }

                            }

                        }

                    }

                }

            }

        }

    }

}
