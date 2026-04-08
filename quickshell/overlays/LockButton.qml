import Qt5Compat.GraphicalEffects
import QtMultimedia
import QtQuick
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Shapes
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Io
import Quickshell.Services.Pam
import Quickshell.Wayland
import Quickshell.Widgets
import qs.components.styles
import qs.components.texts
import qs.overlays

Item {
    id: root

    property int currentIndex: 0
    default property list<LockAction> action
    property bool keyboardMode: false

    signal unlock()

    Component.onCompleted: forceActiveFocus()
    Keys.onPressed: (event) => {
        root.keyboardMode = true;
        const maxIndex = action.length; // 0 = UNLOCK, sisanya action
        if (event.key === Qt.Key_Right) {
            currentIndex = Math.min(currentIndex + 1, maxIndex);
            hoverSound.play();
            event.accepted = true;
        } else if (event.key === Qt.Key_Left) {
            currentIndex = Math.max(currentIndex - 1, 0);
            hoverSound.play();
            event.accepted = true;
        } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
            if (currentIndex === 0)
                root.unlock();
            else
                action[currentIndex - 1].exec();
            event.accepted = true;
        }
    }
    width: 300
    height: 40

    SoundEffect {
        id: hoverSound

        source: "../assets/fx/hover.wav"
    }

    RowLayout {
        anchors.fill: parent
        Layout.fillWidth: true
        Layout.fillHeight: true
        spacing: 5

        Rectangle {
            id: extraButton

            width: 100
            height: 40
            color: "transparent"

            Rectangle {
                z: 2
                border.color: (ma2.containsMouse && !root.keyboardMode) || root.currentIndex === 0 ? Colors.redx70 : Colors.redx40
                width: 15
                height: 3
                anchors.verticalCenter: parent.verticalCenter
                color: "transparent"
            }

            LockBtnCell {
                z: 1
                boxWidth: extraButton.width
                boxHeight: extraButton.height
                bgColor: (ma2.containsMouse && !root.keyboardMode) || root.currentIndex === 0 ? Colors.blackx80 : Colors.blackx70
                borderColor: (ma2.containsMouse && !root.keyboardMode) || root.currentIndex === 0 ? Colors.redx70 : Colors.redx40
                borderWidth: 1
            }

            Text {
                z: 3
                text: "UNLOCK"
                font.pointSize: Texts.xxs
                anchors.centerIn: parent
                font.bold: true
                font.family: "Rajdhani"
                color: (ma2.containsMouse && !root.keyboardMode) || root.currentIndex === 0 ? Colors.redx70 : Colors.redx40
            }

            MouseArea {
                id: ma2

                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    root.keyboardMode = false;
                    hoverSound.play();
                }
                onClicked: {
                    root.unlock();
                    console.log("input password focus");
                }
            }

        }

        Repeater {
            model: action

            delegate: Rectangle {
                id: cta

                required property LockAction modelData
                required property int index

                width: 100
                height: 40
                Layout.fillHeight: true
                color: "transparent"

                Rectangle {
                    z: 2
                    border.color: (ma.containsMouse && !root.keyboardMode) || root.currentIndex === index + 1 ? Colors.redx70 : Colors.redx40
                    width: 15
                    height: 3
                    anchors.verticalCenter: parent.verticalCenter
                    color: "transparent"
                }

                LockBtnCell {
                    z: 1
                    boxWidth: cta.width
                    boxHeight: cta.height
                    bgColor: (ma.containsMouse && !root.keyboardMode) || root.currentIndex === index + 1 ? Colors.blackx80 : Colors.blackx70
                    borderColor: (ma.containsMouse && !root.keyboardMode) || root.currentIndex === index + 1 ? Colors.redx70 : Colors.redx40
                    borderWidth: 1
                }

                Text {
                    z: 3
                    text: modelData.text.toUpperCase()
                    anchors.centerIn: parent
                    font.pointSize: Texts.xxs
                    font.bold: true
                    //font.weight: Font.DemiBold
                    font.family: "Rajdhani"
                    color: (ma.containsMouse && !root.keyboardMode) || root.currentIndex === index + 1 ? Colors.redx70 : Colors.redx40
                }

                MouseArea {
                    id: ma

                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: {
                        root.keyboardMode = false;
                        hoverSound.play();
                    }
                    onClicked: {
                        root.keyboardMode = false;
                        modelData.exec();
                        Qt.quit();
                    }
                }

            }

        }

    }

}
