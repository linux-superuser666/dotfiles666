import Qt5Compat.GraphicalEffects
import QtMultimedia
import QtQuick
import QtQuick.Layouts
import qs.components.buttons
import qs.components.styles
import qs.states

Rectangle {
    id: root

    property int currentIndex: 0
    property bool keyboardMode: true
    default property list<ScreenrecordButton> buttons

    width: 430
    height: 58
    color: "transparent"
    focus: true
    activeFocusOnTab: true
    Component.onCompleted: forceActiveFocus()
    Keys.onPressed: (event) => {
        if (!ScreenrecordState.screenrecordActive)
            return ;

        keyboardMode = true;
        let total = buttons.length;
        let cols = 6;
        let rows = Math.ceil(total / cols);
        let row = Math.floor(currentIndex / cols);
        let col = currentIndex % cols;
        switch (event.key) {
        case Qt.Key_Escape:
            ScreenrecordState.closeScreenrecord();
            event.accepted = true;
            return ;
        case Qt.Key_Return:
        case Qt.Key_Enter:
            buttons[currentIndex].exec();
            event.accepted = true;
            return ;
        case Qt.Key_Right:
            col = (col + 1) % cols;
            break;
        case Qt.Key_Left:
            col = (col - 1 + cols) % cols;
            break;
        case Qt.Key_Down:
            row = (row + 1) % rows;
            break;
        case Qt.Key_Up:
            row = (row - 1 + rows) % rows;
            break;
        default:
            return ;
        }
        let newIndex = row * cols + col;
        if (newIndex < total)
            currentIndex = newIndex;

        event.accepted = true;
    }

    SoundEffect {
        id: hoverSound

        source: "../../assets/fx/hover.wav"
    }

    RowLayout {
        spacing: 2
        anchors.centerIn: parent

        // GRID AREA
        Rectangle {
            width: 430
            height: 58
            color: "transparent"

            GridLayout {
                anchors.centerIn: parent
                width: parent.width
                height: parent.height
                columns: 6
                columnSpacing: 5
                rowSpacing: 1

                Repeater {
                    model: root.buttons

                    delegate: Rectangle {
                        id: shotButton

                        required property ScreenrecordButton modelData
                        required property int index

                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        color: "transparent"

                        MouseArea {
                            id: ma

                            anchors.fill: parent
                            hoverEnabled: true
                            onEntered: {
                                root.keyboardMode = false;
                                hoverSound.play();
                            }
                            onClicked: modelData.exec()
                        }

                        RowLayout {
                            anchors.centerIn: parent
                            spacing: 2

                            Rectangle {
                                width: 11
                                height: 58
                                color: "transparent"

                                WlogoutButtonBracket {
                                    gradStart: Colors.redx40
                                    gradEnd: Colors.redx80
                                    strokeColor: Colors.redx80
                                    strokeWidth: 1
                                    boxWidth: parent.width
                                    boxHeight: parent.height
                                }

                            }

                            Rectangle {
                                width: 55
                                height: 58
                                color: "transparent"

                                WlogoutButtons {
                                    boxWidth: parent.width
                                    boxHeight: parent.height
                                    bgColor: root.keyboardMode ? (root.currentIndex === index ? Colors.redx70 : Colors.blackx80) : (ma.containsMouse ? Colors.redx70 : Colors.blackx80)
                                    borderColor: Colors.redx80
                                    borderWidth: 1
                                }

                                ColumnLayout {
                                    spacing: -5

                                    Text {
                                        id: btnIco

                                        text: "󰑋"
                                        leftPadding: 3
                                        font.pointSize: Texts.xxl
                                        font.family: "mono"
                                        font.weight: Font.Medium
                                        color: root.keyboardMode ? (root.currentIndex === index ? Colors.greyx70 : Colors.redx70) : (ma.containsMouse ? Colors.greyx70 : Colors.redx70)
                                        horizontalAlignment: Text.AlignHCenter
                                        layer.enabled: true
                                        layer.smooth: true

                                        layer.effect: DropShadow {
                                            samples: 17
                                            source: btnIco
                                            horizontalOffset: 0
                                            verticalOffset: 0
                                            radius: 10
                                            color: root.keyboardMode ? (root.currentIndex === index ? Colors.greyx70 : Colors.redx70) : (ma.containsMouse ? Colors.greyx70 : Colors.redx70)
                                        }

                                    }

                                    Text {
                                        id: btnTxt

                                        leftPadding: 5
                                        text: modelData.text
                                        font.pointSize: Texts.xxs
                                        font.family: "Rajdhani"
                                        font.weight: Font.Medium
                                        color: root.keyboardMode ? (root.currentIndex === index ? Colors.greyx70 : Colors.redx70) : (ma.containsMouse ? Colors.greyx70 : Colors.redx70)
                                        horizontalAlignment: Text.AlignHCenter
                                        layer.enabled: true
                                        layer.smooth: true

                                        layer.effect: DropShadow {
                                            samples: 17
                                            source: btnTxt
                                            horizontalOffset: 0
                                            verticalOffset: 0
                                            radius: 10
                                            color: root.keyboardMode ? (root.currentIndex === index ? Colors.greyx70 : Colors.redx70) : (ma.containsMouse ? Colors.greyx70 : Colors.redx70)
                                        }

                                    }

                                }

                            }

                        }

                        Behavior on color {
                            ColorAnimation {
                                duration: 120
                            }

                        }

                    }

                }

            }

        }

    }

}
