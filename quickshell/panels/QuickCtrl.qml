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
import qs.components.fills
import qs.components.icons
import qs.components.presets
import qs.components.styles
import qs.components.texts
import qs.components.toggles
import qs.scripts
import qs.services
import qs.states

PanelWindow {
    id: root

    property bool anyPanelActive: QuickCtrlState.quickCtrlActive
    required property var screen

    WlrLayershell.keyboardFocus: anyPanelActive
    screen: screen
    visible: anyPanelActive
    color: Colors.darkbluex70
    WlrLayershell.layer: WlrLayer.Overlay
    implicitWidth: 1366
    implicitHeight: 768

    SoundEffect {
        id: hoverFx

        source: "../assets/fx/hover.wav"
    }

    IpcHandler {
        function toggle() {
            QuickCtrlState.toggleQuickCtrl();
        }

        target: "quickctrl"
    }

    Brightness {
        id: brightness
    }

    anchors {
        top: true
        right: true
        bottom: true
        left: true
    }

    FocusScope {
        anchors.fill: parent
        focus: true
        Keys.onPressed: (event) => {
            if (!anyPanelActive)
                return ;

            switch (event.key) {
            case Qt.Key_Escape:
                QuickCtrlState.closeQuickCtrl();
                event.accepted = true;
                break;
            case Qt.Key_Left:
                // brightness down
                rotary.value = Math.max(rotary.minValue, rotary.value - 5);
                event.accepted = true;
                break;
            case Qt.Key_Right:
                // brightness up
                rotary.value = Math.min(rotary.maxValue, rotary.value + 5);
                event.accepted = true;
                break;
            case Qt.Key_Down:
                // volume down
                rotaryx.value = Math.max(rotaryx.minValue, rotaryx.value - 5);
                event.accepted = true;
                break;
            case Qt.Key_Up:
                // volume up
                rotaryx.value = Math.min(rotaryx.maxValue, rotaryx.value + 5);
                event.accepted = true;
                break;
            }
        }

        ColumnLayout {
            z: 1
            anchors.centerIn: parent
            spacing: 10

            Rectangle {
                width: 350
                height: 350
                color: "transparent"
                Layout.alignment: Qt.AlignCenter

                Rectangle {
                    id: iconsTrack

                    width: 340
                    height: 340
                    radius: width / 2
                    anchors.centerIn: parent
                    border.color: Colors.redx30
                    color: Colors.darkbluex10
                }

                Rectangle {
                    width: 350
                    height: 350
                    radius: width / 2
                    anchors.centerIn: parent
                    border.color: Colors.redx10
                    color: "transparent"

                    Rectangle {
                        width: 200
                        height: 200
                        radius: width / 2
                        anchors.centerIn: parent
                        border.color: Colors.redx10
                        color: "transparent"

                        Rectangle {
                            width: 195
                            height: 195
                            radius: width / 2
                            anchors.centerIn: parent
                            border.color: Colors.redx30
                            color: Colors.darkbluex

                            Rectangle {
                                width: 195
                                height: 195
                                opacity: 0.4
                                radius: width / 2
                                anchors.centerIn: parent

                                gradient: Gradient {
                                    orientation: Gradient.Vertical

                                    GradientStop {
                                        position: 0
                                        color: Colors.darkbluex10
                                    }

                                    GradientStop {
                                        position: 0.5
                                        color: Colors.greyx10
                                    }

                                    GradientStop {
                                        position: 1
                                        color: Colors.greyx10
                                    }

                                }

                            }

                            Image {
                                anchors.centerIn: parent
                                width: 190
                                height: 190
                                opacity: 0.5
                                source: "../assets/icons/sigil.png"
                                fillMode: Image.PreserveAspectFit
                            }

                        }

                    }

                }

                //icons
                Rectangle {
                    width: 375
                    height: 375
                    anchors.centerIn: parent
                    color: "transparent"

                    ColumnLayout {
                        anchors.fill: parent
                        spacing: 0

                        Rectangle {
                            Layout.fillWidth: true
                            Layout.alignment: Qt.AlignCenter
                            Layout.preferredHeight: 35
                            color: "transparent"

                            Rectangle {
                                id: fullIco

                                width: 35
                                height: 35
                                anchors.centerIn: parent
                                border.color: Colors.redx30
                                radius: 100
                                color: Colors.darkbluex70
                                layer.enabled: true
                                layer.smooth: true

                                Image {
                                    anchors.centerIn: parent
                                    width: 25
                                    opacity: 0.5
                                    height: 25
                                    fillMode: Image.PreserveAspectFit
                                    source: "../assets/icons/light/sun.png"
                                }

                                layer.effect: DropShadow {
                                    samples: 17
                                    source: fullIco
                                    horizontalOffset: 0
                                    verticalOffset: 0
                                    radius: 10
                                    color: Colors.redx30
                                }

                            }

                        }

                        Item {
                            Layout.fillHeight: true
                        }

                        Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 35
                            color: "transparent"

                            RowLayout {
                                anchors.fill: parent
                                spacing: 0

                                Rectangle {
                                    id: medIco

                                    Layout.preferredHeight: 35
                                    Layout.preferredWidth: 35
                                    border.color: Colors.redx30
                                    radius: 100
                                    color: Colors.darkbluex70
                                    layer.enabled: true
                                    layer.smooth: true

                                    Image {
                                        width: 25
                                        height: 25
                                        opacity: 0.5
                                        anchors.centerIn: parent
                                        fillMode: Image.PreserveAspectFit
                                        source: "../assets/icons/light/cloud.png"
                                    }

                                    layer.effect: DropShadow {
                                        samples: 17
                                        source: medIco
                                        horizontalOffset: 0
                                        verticalOffset: 0
                                        radius: 10
                                        color: Colors.redx30
                                    }

                                }

                                Item {
                                    Layout.fillWidth: true
                                }

                                Rectangle {
                                    id: smallICo

                                    Layout.preferredHeight: 35
                                    Layout.preferredWidth: 35
                                    color: Colors.darkbluex70
                                    border.color: Colors.redx30
                                    radius: 100
                                    layer.enabled: true
                                    layer.smooth: true

                                    Image {
                                        width: 18
                                        opacity: 0.9
                                        height: 18
                                        anchors.centerIn: parent
                                        fillMode: Image.PreserveAspectFit
                                        source: "../assets/icons/light/moon.png"
                                    }

                                    layer.effect: DropShadow {
                                        samples: 17
                                        source: smallICo
                                        horizontalOffset: 0
                                        verticalOffset: 0
                                        radius: 10
                                        color: Colors.redx30
                                    }

                                }

                            }

                        }

                        Item {
                            Layout.fillHeight: true
                        }

                        Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 35
                            color: "transparent"
                            radius: 100

                            Rectangle {
                                id: halfIco

                                width: 35
                                height: 35
                                anchors.centerIn: parent
                                border.color: Colors.redx40
                                radius: 100
                                color: Colors.darkbluex70
                                layer.enabled: true
                                layer.smooth: true

                                Image {
                                    anchors.centerIn: parent
                                    width: 27
                                    opacity: 0.5
                                    height: 27
                                    fillMode: Image.PreserveAspectFit
                                    source: "../assets/icons/light/sunset.png"
                                }

                                layer.effect: DropShadow {
                                    samples: 17
                                    source: halfIco
                                    horizontalOffset: 0
                                    verticalOffset: 0
                                    radius: 10
                                    color: Colors.redx40
                                }

                            }

                        }

                    }

                }

                Rectangle {
                    //slider
                    width: 0
                    anchors.centerIn: parent
                    height: 340
                    color: "transparent"
                    border.color: Colors.redx30
                    focus: true

                    WheelHandler {
                        onWheel: (event) => {
                            if (event.angleDelta.y > 0)
                                dial.value = Math.min(dial.to, dial.value + 5);
                            else
                                dial.value = Math.max(dial.from, dial.value - 5);
                        }
                    }

                    Item {
                        id: rotary

                        property real minValue: 0
                        property real maxValue: 100
                        property real value: 100
                        property real startAngle: -90 + 90
                        property real sweepAngle: 270
                        property real angleDeg: startAngle + (value / 100) * sweepAngle
                        property real angleRad: angleDeg * Math.PI / 180

                        function setPercent(p) {
                            value = p;
                        }

                        anchors.centerIn: parent
                        width: 300
                        height: 300
                        onValueChanged: {
                            const mappedValue = 25 + (value * 0.75);
                            brightness.updateBrightness(mappedValue);
                            trackCanvas.requestPaint();
                        }

                        MouseArea {
                            function update(mx, my) {
                                const dx = mx - width / 2;
                                const dy = my - height / 2;
                                let angle = Math.atan2(dy, dx) * 180 / Math.PI;
                                if (angle < 0)
                                    angle += 360;

                                let relative = angle - rotary.startAngle;
                                if (relative < 0)
                                    relative += 360;

                                relative = Math.max(0, Math.min(rotary.sweepAngle, relative));
                                rotary.value = (relative / rotary.sweepAngle) * 100;
                            }

                            anchors.fill: parent
                            onPressed: update(mouseX, mouseY)
                            onPositionChanged: update(mouseX, mouseY)
                        }

                        Canvas {
                            id: trackCanvas

                            anchors.fill: parent
                            onPaint: {
                                const ctx = getContext("2d");
                                ctx.reset();
                                const cx = width / 2;
                                const cy = height / 2;
                                const r = width / 2 - 20;
                                const start = rotary.startAngle * Math.PI / 180;
                                const end = rotary.angleRad;
                                ctx.beginPath();
                                ctx.lineWidth = 20;
                                ctx.strokeStyle = Colors.darkredx;
                                ctx.arc(cx, cy, r, 0, Math.PI * 2);
                                ctx.stroke();
                                ctx.beginPath();
                                ctx.lineWidth = 20;
                                ctx.lineCap = "round";
                                ctx.strokeStyle = Colors.cyanx40;
                                ctx.arc(cx, cy, r, start, end);
                                ctx.stroke();
                                const gapPx = 6;
                                const segmentPx = 30;
                                const outerOffset = 10;
                                const outerWidth = 5;
                                const outerR = r + outerOffset;
                                const outerSegAngle = segmentPx / outerR;
                                const outerGapAngle = gapPx / outerR;
                                ctx.lineWidth = outerWidth;
                                ctx.lineCap = "round";
                                ctx.strokeStyle = Colors.cyanx70;
                                let current = start;
                                while (current < end) {
                                    let segEnd = current + outerSegAngle;
                                    if (segEnd > end)
                                        segEnd = end;

                                    ctx.beginPath();
                                    ctx.arc(cx, cy, outerR, current, segEnd);
                                    ctx.stroke();
                                    current += outerSegAngle + outerGapAngle;
                                }
                                ctx.strokeStyle = Colors.redx30;
                                current = 0;
                                while (current < Math.PI * 2) {
                                    let segEnd = current + outerSegAngle;
                                    if (segEnd > Math.PI * 2)
                                        segEnd = Math.PI * 2;

                                    ctx.beginPath();
                                    ctx.arc(cx, cy, outerR, current, segEnd);
                                    ctx.stroke();
                                    current += outerSegAngle + outerGapAngle;
                                }
                                const innerOffset = 9;
                                const innerWidth = 3;
                                const innerR = r - innerOffset;
                                const innerSegAngle = segmentPx / innerR;
                                const innerGapAngle = gapPx / innerR;
                                ctx.lineWidth = innerWidth;
                                ctx.strokeStyle = Colors.cyanx40;
                                current = start;
                                while (current < end) {
                                    let segEnd = current + innerSegAngle;
                                    if (segEnd > end)
                                        segEnd = end;

                                    ctx.beginPath();
                                    ctx.arc(cx, cy, innerR, current, segEnd);
                                    ctx.stroke();
                                    current += innerSegAngle + innerGapAngle;
                                }
                                ctx.strokeStyle = Colors.redx30;
                                current = 0;
                                while (current < Math.PI * 2) {
                                    let segEnd = current + innerSegAngle;
                                    if (segEnd > Math.PI * 2)
                                        segEnd = Math.PI * 2;

                                    ctx.beginPath();
                                    ctx.arc(cx, cy, innerR, current, segEnd);
                                    ctx.stroke();
                                    current += innerSegAngle + innerGapAngle;
                                }
                            }
                        }

                        Rectangle {
                            property real r: rotary.width / 2 - width

                            width: 20
                            height: 20
                            radius: 100
                            color: Colors.cyanx40
                            border.color: Colors.cyanx70
                            x: rotary.width / 2 + r * Math.cos(rotary.angleRad) - width / 2
                            y: rotary.height / 2 + r * Math.sin(rotary.angleRad) - height / 2
                        }

                        Rectangle {
                            property real r: rotary.width / 2 - width
                            property real decoAngleDeg: rotary.startAngle + (0 * rotary.sweepAngle)
                            property real decoAngleRad: decoAngleDeg * Math.PI / 180

                            width: 20
                            height: 20
                            radius: 100
                            color: Colors.redx
                            border.color: Colors.darkbluex
                            border.width: 5
                            x: rotary.width / 2 + r * Math.cos(decoAngleRad) - width / 2
                            y: rotary.height / 2 + r * Math.sin(decoAngleRad) - height / 2
                        }

                    }

                }

            }

        }

    }

}
