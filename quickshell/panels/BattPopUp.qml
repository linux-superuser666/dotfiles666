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

    property bool anyPanelActive: BattState.battPopupVisible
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
            BattState.hideBattPopup();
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
        left: 200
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
                opacity: 1
                color: "transparent"
                Layout.alignment: Qt.AlignTop | Qt.AlignLeft
                clip: true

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
                            boxWidth: parent.width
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
                                anchors.centerIn: parent
                                spacing: 0

                                Rectangle {
                                    id: siriWaveRx

                                    Layout.preferredWidth: 95
                                    Layout.preferredHeight: 60
                                    color: "transparent"

                                    Canvas {
                                        id: waveCanvasRx

                                        property real phase: 0
                                        property real speed: 0.25
                                        property int waveCount: 10
                                        property real baseAmplitudeRatio: 0.35 // proporsional terhadap tinggi parent

                                        function drawWaveLayer(amplFactor, offset, alpha) {
                                            var ctx = getContext("2d");
                                            ctx.strokeStyle = Colors.redx80;
                                            ctx.globalAlpha = alpha;
                                            ctx.lineWidth = 0.5;
                                            ctx.beginPath();
                                            for (var x = 0; x < width; x++) {
                                                var t = x / width * Math.PI * 2;
                                                var envelope = Math.sin(Math.PI * x / width); // ujung kiri/kanan lebih kecil
                                                var y = height / 2 + amplFactor * height * baseAmplitudeRatio * Math.sin(2 * Math.PI * 0.03 * x + phase + offset) * envelope;
                                                if (x === 0)
                                                    ctx.moveTo(x, y);
                                                else
                                                    ctx.lineTo(x, y);
                                            }
                                            ctx.stroke();
                                            ctx.globalAlpha = 1;
                                        }

                                        width: parent.width
                                        height: parent.height
                                        onPaint: {
                                            var ctx = getContext("2d");
                                            ctx.reset();
                                            ctx.fillStyle = "transparent"; // background hitam
                                            ctx.fillRect(0, 0, width, height);
                                            for (var i = 0; i < waveCanvasRx.waveCount; i++) {
                                                var amplFactor = 1 - i * 0.15; // layer belakang lebih kecil
                                                var offset = i * Math.PI / 3;
                                                var alpha = 1 - i * 0.2; // layer belakang lebih transparan
                                                drawWaveLayer(amplFactor, offset, alpha);
                                            }
                                        }

                                        Timer {
                                            interval: 16
                                            running: anyPanelActive
                                            repeat: anyPanelActive
                                            onTriggered: {
                                                waveCanvasRx.phase += waveCanvasRx.speed;
                                                waveCanvasRx.requestPaint();
                                            }
                                        }

                                    }

                                }

                                Rectangle {
                                    Layout.preferredWidth: 60
                                    Layout.preferredHeight: 60
                                    color: "transparent"
                                    radius: 60 / 2
                                    clip: true
                                    Layout.alignment: Qt.AlignVCenter
                                    border.color: Colors.redx40

                                    Rectangle {
                                        width: 55
                                        height: 55
                                        radius: width / 2
                                        color: "transparent"
                                        anchors.centerIn: parent
                                        border.color: Colors.greyx10

                                        AcPower {
                                            active: UpowerService.isCharging
                                            anchors.centerIn: parent
                                        }

                                        DcPower {
                                            charging: !UpowerService.isCharging
                                            anchors.centerIn: parent
                                        }

                                    }

                                    Rectangle {
                                        width: 65
                                        height: 65
                                        radius: width / 2
                                        color: "transparent"
                                        anchors.centerIn: parent
                                        border.color: Colors.greyx30
                                    }

                                    OpacityMask {
                                        anchors.fill: parent
                                        source: particleCanvas

                                        maskSource: Rectangle {
                                            width: particleCanvas.width
                                            height: particleCanvas.height
                                            radius: width / 2
                                        }

                                    }

                                    Canvas {
                                        id: particleCanvas

                                        property int particleCount: 100
                                        property var particles: []

                                        anchors.fill: parent
                                        onPaint: {
                                            var ctx = getContext("2d");
                                            ctx.clearRect(0, 0, width, height);
                                            ctx.fillStyle = Colors.yellow_goldx10;
                                            for (var i = 0; i < particles.length; i++) {
                                                var p = particles[i];
                                                ctx.beginPath();
                                                ctx.arc(p.x, p.y, p.size, 0, 2 * Math.PI);
                                                ctx.fill();
                                            }
                                        }
                                        Component.onCompleted: {
                                            for (var i = 0; i < particleCount; i++) {
                                                particles.push({
                                                    "x": Math.random() * width,
                                                    "y": Math.random() * height,
                                                    "size": Math.random() * 0.2 + 1,
                                                    "vx": (Math.random() - 0.5) * 1.5,
                                                    "vy": (Math.random() - 0.5) * 1.5
                                                });
                                            }
                                        }

                                        Timer {
                                            interval: 48
                                            running: anyPanelActive
                                            repeat: anyPanelActive
                                            onTriggered: {
                                                for (var i = 0; i < particleCanvas.particles.length; i++) {
                                                    var p = particleCanvas.particles[i];
                                                    p.x += p.vx;
                                                    p.y += p.vy;
                                                    if (p.x < 0)
                                                        p.x = particleCanvas.width;

                                                    if (p.x > particleCanvas.width)
                                                        p.x = 0;

                                                    if (p.y < 0)
                                                        p.y = particleCanvas.height;

                                                    if (p.y > particleCanvas.height)
                                                        p.y = 0;

                                                }
                                                particleCanvas.requestPaint();
                                            }
                                        }

                                    }

                                }

                                Rectangle {
                                    id: siriWaveTx

                                    Layout.preferredWidth: 94
                                    Layout.preferredHeight: 60
                                    color: "transparent"

                                    Canvas {
                                        id: waveCanvas

                                        property real phase: 0
                                        property real speed: 0.25
                                        property int waveCount: 10
                                        property real baseAmplitudeRatio: 0.35 // proporsional terhadap tinggi parent

                                        function drawWaveLayer(amplFactor, offset, alpha) {
                                            var ctx = getContext("2d");
                                            ctx.strokeStyle = Colors.redx80;
                                            ctx.globalAlpha = alpha;
                                            ctx.lineWidth = 0.5;
                                            ctx.beginPath();
                                            for (var x = 0; x < width; x++) {
                                                var t = x / width * Math.PI * 2;
                                                var envelope = Math.sin(Math.PI * x / width); // ujung kiri/kanan lebih kecil
                                                var y = height / 2 + amplFactor * height * baseAmplitudeRatio * Math.sin(2 * Math.PI * 0.03 * x + phase + offset) * envelope;
                                                if (x === 0)
                                                    ctx.moveTo(x, y);
                                                else
                                                    ctx.lineTo(x, y);
                                            }
                                            ctx.stroke();
                                            ctx.globalAlpha = 1;
                                        }

                                        width: parent.width
                                        height: parent.height
                                        onPaint: {
                                            var ctx = getContext("2d");
                                            ctx.reset();
                                            ctx.fillStyle = "transparent"; // background hitam
                                            ctx.fillRect(0, 0, width, height);
                                            for (var i = 0; i < waveCanvas.waveCount; i++) {
                                                var amplFactor = 1 - i * 0.15; // layer belakang lebih kecil
                                                var offset = i * Math.PI / 3;
                                                var alpha = 1 - i * 0.2; // layer belakang lebih transparan
                                                drawWaveLayer(amplFactor, offset, alpha);
                                            }
                                        }

                                        Timer {
                                            interval: 16
                                            running: anyPanelActive
                                            repeat: anyPanelActive
                                            onTriggered: {
                                                waveCanvas.phase += waveCanvas.speed;
                                                waveCanvas.requestPaint();
                                            }
                                        }

                                    }

                                }

                            }

                            RowLayout {
                                anchors.verticalCenter: parent.verticalCenter
                                spacing: 0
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
