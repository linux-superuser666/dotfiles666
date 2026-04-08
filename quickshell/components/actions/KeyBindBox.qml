import QtMultimedia
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import qs.components.fills
import qs.components.sliders
import qs.components.styles
import qs.components.texts

Rectangle {
    id: root

    property string keyOne: "Super"
    property bool keyOneUse: true
    property string keyTwo: "C"
    property bool keyTwoUse: true
    property string action: "Panel"
    property int itemWidth: 660
    property int itemHeight: 30
    property bool hovered: false

    width: root.itemWidth
    height: root.itemHeight
    color: "transparent"

    SoundEffect {
        id: hoverSound

        source: "../../assets/fx/hover.wav"
        volume: 0.5
    }

    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        onEntered: {
            root.hovered = true;
            if (!hoverSound.playing)
                hoverSound.play();

        }
        onExited: root.hovered = false
    }

    Rectangle {
        z: 1
        width: 300
        height: 5
        anchors.verticalCenter: parent.verticalCenter
        visible: root.hovered
        opacity: root.hovered ? 1 : 0

        Behavior on opacity {
            NumberAnimation {
                duration: 250
                easing.type: Easing.InOutQuad
            }

        }

        gradient: Gradient {
            orientation: Gradient.Horizontal

            GradientStop {
                position: 0
                color: "transparent"
            }

            GradientStop {
                position: 0.5
                color: Colors.greyx30
            }

            GradientStop {
                position: 1
                color: "transparent"
            }

        }

    }

    RowLayout {
        spacing: 0
        anchors.fill: parent
        z: 2

        Rajdhani {
            fontWeight: "semibold"
            size: Texts.sm
            pl: 15
            text: root.action
            color: root.hovered ? Colors.greyx : Colors.redx

            Behavior on color {
                ColorAnimation {
                    duration: 250
                    easing.type: Easing.InOutQuad
                }

            }

        }

        FillX {
        }

        Rectangle {
            implicitWidth: 300
            implicitHeight: 30
            color: "transparent"
            Layout.alignment: Qt.AlignCenter

            SliderFrame {
                anchors.fill: parent
                bgColor: Colors.blackx
                borderColor: root.hovered ? Colors.greyx40 : Colors.redx30
                borderWidth: 1
            }

            RowLayout {
                spacing: 5
                anchors.centerIn: parent

                Rajdhani {
                    visible: root.keyOneUse
                    text: root.keyOne
                    color: Colors.greyx
                    size: Texts.sm
                    fontWeight: "bold"
                }

                Rectangle {
                    visible: root.keyTwoUse
                    width: keyTextItem.implicitWidth
                    height: keyTextItem.implicitHeight
                    color: "transparent"
                    radius: 3
                    border.width: 2
                    border.color: root.hovered ? Colors.greyx : Colors.greyx

                    Text {
                        id: keyTextItem

                        text: root.keyTwo
                        topPadding: 2
                        rightPadding: 5
                        bottomPadding: 1
                        leftPadding: 5
                        font.family: "Rajdhani"
                        color: Colors.greyx
                        font.pixelSize: Texts.sm
                        font.weight: Font.Bold
                        font.capitalization: Font.AllUppercase
                    }

                    Behavior on border.color {
                        ColorAnimation {
                            duration: 250
                            easing.type: Easing.InOutQuad
                        }

                    }

                }

            }

        }

    }

}
