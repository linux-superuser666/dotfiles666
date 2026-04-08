import Qt5Compat.GraphicalEffects
import QtMultimedia
import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Basic
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import qs.components.animations
import qs.components.borders
import qs.components.brackets
import qs.components.buttons
import qs.components.cells
import qs.components.decorations
import qs.components.fills
import qs.components.icons
import qs.components.presets
import qs.components.sliders
import qs.components.styles
import qs.components.texts

Rectangle {
    id: root

    property int mixerWidth: 660
    property int mixerHeight: 25
    property int slideWidth: 300
    property int slideRute: 240
    property color knbColor: Colors.redx40
    property color brdColor: Colors.redx70
    property bool rowHovered: false
    property bool knobHovered: false
    property bool ruteHovered: false
    property bool hovered: rowHovered || knobHovered || ruteHovered

    width: root.mixerWidth
    height: root.mixerHeight
    color: "transparent"

    Brightness {
        id: brightness
    }

    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        onEntered: {
            root.rowHovered = true;
            if (!hoverSound.playing)
                hoverSound.play();

        }
        onExited: {
            root.rowHovered = false;
        }
    }

    SoundEffect {
        id: hoverSound

        source: "../assets/fx/hover.wav"
        volume: 0.5
    }

    Rectangle {
        z: 1
        width: 300
        height: 5
        anchors.verticalCenter: parent.verticalCenter
        visible: root.hovered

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

    ColumnLayout {
        spacing: 0
        anchors.fill: parent

        RowLayout {
            spacing: 5
            Layout.alignment: Qt.AlignCenter

            // 🔥 TITLE
            Rajdhani {
                text: "Brightness"
                Layout.alignment: Qt.AlignCenter
                color: root.hovered ? Colors.greyx : Colors.redx
                size: Texts.sm
                pl: 10
            }

            FillX {
            }

            Rectangle {
                implicitWidth: root.slideWidth
                implicitHeight: 22
                color: "transparent"
                Layout.alignment: Qt.AlignCenter

                SliderFrame {
                    anchors.fill: parent
                    bgColor: Colors.blackx
                    borderColor: root.hovered ? Colors.greyx40 : Colors.redx30
                    borderWidth: 1
                }

                Rectangle {
                    z: 1
                    implicitWidth: root.slideWidth
                    implicitHeight: 22
                    color: "transparent"

                    Rectangle {
                        width: root.slideRute
                        anchors.centerIn: parent
                        height: 1
                        color: Colors.redx30
                    }

                    RowLayout {
                        anchors.fill: parent

                        Rectangle {
                            width: 25
                            height: 14
                            color: "transparent"

                            Item {
                                anchors.centerIn: parent
                                width: 10
                                height: 9

                                Cevron {
                                    anchors.fill: parent
                                    direction: "left"
                                }

                            }

                            MouseArea {
                                cursorShape: Qt.PointingHandCursor
                                anchors.fill: parent
                                onClicked: console.log("down")
                            }

                        }

                        FillX {
                        }

                        Rectangle {
                            width: 25
                            height: 14
                            color: "transparent"

                            Item {
                                width: 10
                                height: 9
                                anchors.centerIn: parent

                                Cevron {
                                    anchors.fill: parent
                                    direction: "right"
                                }

                            }

                            MouseArea {
                                cursorShape: Qt.PointingHandCursor
                                anchors.fill: parent
                                onClicked: console.log("up")
                            }

                        }

                    }

                }

                Slider {
                    id: control

                    property bool dragging: false

                    hoverEnabled: true
                    onHoveredChanged: root.ruteHovered = hovered
                    z: 2
                    anchors.centerIn: parent
                    Layout.preferredWidth: root.slideWidth
                    value: brightness.brightness / 100
                    onPressedChanged: dragging = pressed
                    onMoved: {
                        if (!dragging)
                            return ;

                        brightness.updateBrightness(Math.round(value * 100));
                    }

                    Binding {
                        target: control
                        property: "value"
                        value: brightness.brightness / 100
                        when: !control.dragging
                    }

                    background: Rectangle {
                        x: control.leftPadding
                        y: control.topPadding + control.availableHeight / 2 - height / 2
                        implicitWidth: root.slideRute
                        implicitHeight: 22
                        width: control.availableWidth
                        height: implicitHeight
                        color: "transparent"
                    }

                    handle: Rectangle {
                        x: control.leftPadding + control.visualPosition * (control.availableWidth - width)
                        y: control.topPadding + control.availableHeight / 2 - height / 2
                        implicitWidth: 36
                        implicitHeight: 18
                        color: "transparent"

                        // 🔥 HOVER KHUSUS KNOB
                        MouseArea {
                            anchors.fill: parent
                            hoverEnabled: true
                            onEntered: root.knobHovered = true
                            onExited: root.knobHovered = false
                            acceptedButtons: Qt.NoButton
                        }

                        SliderKnob {
                            anchors.fill: parent
                            bgColor: root.knbColor
                            borderColor: root.brdColor
                        }

                        Text {
                            anchors.centerIn: parent
                            color: Colors.greyx
                            font.weight: Font.Medium
                            font.pixelSize: Texts.sm
                            font.family: "Rajdhani"
                            text: `${brightness.brightness}`
                        }

                    }

                }

            }

        }

    }

}
