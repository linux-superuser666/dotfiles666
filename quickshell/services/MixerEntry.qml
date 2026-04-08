import Qt5Compat.GraphicalEffects
import QtMultimedia
import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Basic
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Services.Pipewire
import Quickshell.Wayland
import Quickshell.Widgets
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
import qs.components.toggles
import qs.panels
import qs.scripts
import qs.services
import qs.states

Rectangle {
    id: root

    required property PwNode node
    property int mixerWidth: 650
    property int mixerHeight: 25
    property int slideWidth: 300
    property int slideRute: 240
    property color knbColor: Colors.redx40
    property color brdColor: Colors.redx70
    property bool hovered: rowHovered || knobHovered || muteHovered || ruteHovered
    property bool rowHovered: false
    property bool muteHovered: false
    property bool knobHovered: false
    property bool ruteHovered: false

    width: root.mixerWidth
    height: root.mixerHeight
    color: "transparent"

    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        onEntered: {
            root.rowHovered = true;
            if (!hoverSound.playing)
                hoverSound.play();

        }
        onExited: root.rowHovered = false
    }

    SoundEffect {
        id: hoverSound

        source: "../assets/fx/hover.wav"
        volume: 0.5
    }

    // bind the node so we can read its properties
    PwObjectTracker {
        objects: [node]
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

    ColumnLayout {
        spacing: 0
        anchors.fill: parent

        RowLayout {
            spacing: 5
            Layout.alignment: Qt.AlignCenter

            Text {
                // application.name -> description -> name
                text: {
                    // pastikan appName selalu string
                    let appName = "";
                    if (node && node.properties && node.properties["application.name"])
                        appName = node.properties["application.name"];
                    else if (node && node.description && node.description !== "")
                        appName = node.description;
                    else if (node && node.name)
                        appName = node.name;
                    let mediaName = "";
                    if (node && node.properties && node.properties["media.name"])
                        mediaName = node.properties["media.name"];

                    return mediaName !== "" ? `${appName} - ${mediaName}` : appName;
                }
                // text: {
                //      const app = node.properties["application.name"] ?? (node.description != "" ? node.description : node.name);
                //     const media = node.properties["media.name"];
                //     return media != undefined ? `${app} - ${media}` : app;
                //  }
                Layout.fillWidth: true
                Layout.maximumWidth: 200
                Layout.alignment: Qt.AlignCenter
                color: root.hovered ? Colors.greyx : Colors.redx
                font.pixelSize: 12
                elide: Text.ElideRight
                maximumLineCount: 1
                wrapMode: Text.NoWrap

                Behavior on color {
                    ColorAnimation {
                        duration: 250
                        easing.type: Easing.InOutQuad
                    }

                }

            }

            FillX {
            }

            Button {
                id: mute

                hoverEnabled: true
                onHoveredChanged: root.muteHovered = hovered
                //  onClicked: node.audio.muted = !node.audio.muted
                onClicked: {
                    if (node && node.audio)
                        node.audio.muted = !node.audio.muted;

                }

                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true
                    acceptedButtons: Qt.NoButton
                    onEntered: root.muteHovered = true
                    onExited: root.muteHovered = false
                }

                contentItem: Rajdhani {
                    //  text: node.audio.muted ? "inactive" : "active"
                    text: (node && node.audio && node.audio.muted) ? "inactive" : "active"
                    uppercase: true
                    pl: 10
                    opacity: enabled ? 1 : 0.3
                    color: mute.hovered ? Colors.greyx : (mute.down ? Colors.redx : Colors.redx40)

                    Behavior on color {
                        ColorAnimation {
                            duration: 250
                            easing.type: Easing.InOutQuad
                        }

                    }

                }

                background: Rectangle {
                    implicitWidth: 80
                    implicitHeight: 20
                    opacity: enabled ? 1 : 0.3
                    color: "transparent"
                    anchors.verticalCenter: parent.verticalCenter

                    CybrButton {
                        text: mute.text
                        btnColor: Colors.blackx80
                        textColor: Colors.redx
                        btnWidth: 80
                        btnHeight: 20
                        borderColor: mute.hovered ? Colors.greyx40 : (mute.down ? Colors.redx70 : Colors.redx30)

                        Behavior on borderColor {
                            ColorAnimation {
                                duration: 250
                                easing.type: Easing.InOutQuad
                            }

                        }

                    }

                }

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

                    Behavior on borderColor {
                        ColorAnimation {
                            duration: 250
                            easing.type: Easing.InOutQuad
                        }

                    }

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
                    // onMoved: {
                    //     if (!control.dragging)
                    //         return ;
                    //  if (node && node.audio)
                    //      node.audio.volume = value;
                    //}
                    //  Binding {
                    //      target: control
                    //      property: "value"
                    //     value: node && node.audio ? node.audio.volume : 0
                    //     when: !control.dragging
                    // }

                    id: control

                    property bool dragging: false

                    hoverEnabled: true
                    onHoveredChanged: root.ruteHovered = hovered
                    z: 2
                    anchors.centerIn: parent
                    Layout.preferredWidth: root.slideWidth
                    value: 0
                    onPressedChanged: {
                        dragging = pressed;
                    }
                    onMoved: {
                        if (!control.dragging)
                            return ;

                        if (node && node.audio)
                            node.audio.volume = value;

                    }

                    Binding {
                        target: control
                        property: "value"
                        value: (node && node.audio) ? node.audio.volume : 0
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
                        width: implicitWidth
                        height: implicitHeight
                        color: "transparent"

                        MouseArea {
                            anchors.fill: parent
                            hoverEnabled: true
                            acceptedButtons: Qt.NoButton
                            onEntered: root.knobHovered = true
                            onExited: root.knobHovered = false
                        }

                        SliderKnob {
                            anchors.fill: parent
                            bgColor: root.knbColor
                            borderColor: root.brdColor
                        }

                        Text {
                            //  text: `${Math.floor((node && node.audio ? node.audio.volume : 0) * 100)}`

                            anchors.centerIn: parent
                            color: Colors.greyx
                            font.weight: Font.Medium
                            font.pixelSize: Texts.sm
                            font.family: "Rajdhani"
                            text: `${Math.floor((node && node.audio ? node.audio.volume : 0) * 100)}`
                        }

                    }

                }

            }

        }

    }

}
