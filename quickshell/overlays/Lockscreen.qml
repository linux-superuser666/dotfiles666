import Qt5Compat.GraphicalEffects
import QtCore
import QtMultimedia
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Shapes
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Services.Pam
import Quickshell.Wayland
import Quickshell.Widgets
import qs.components.actions
import qs.components.animations
import qs.components.borders
import qs.components.brackets
import qs.components.buttons
import qs.components.decorations
import qs.components.fills
import qs.components.icons
import qs.components.presets
import qs.components.sliders
import qs.components.styles
import qs.components.texts
import qs.components.toggles
import qs.overlays
import qs.scripts
import qs.services
import qs.states

PanelWindow {
    id: root

    property bool lockActive: false
    required property var screen
    property real panelWidth: 1366
    property real panelHeight: 768
    property real shakeOffset: 0
    property int logStep: 0
    property int totalLogs: 16
    property int progressValue: 0
    property string username: StandardPaths.writableLocation(StandardPaths.HomeLocation).toString().replace("file://", "").split("/").pop()

    function focusPassword() {
        passwordField.forceActiveFocus();
    }

    function toggleLock() {
        lockActive = !lockActive;
    }

    function resetLockState() {
        logTimer.stop();
        logStep = 0;
        progressValue = 0;
        passwordField.text = "";
    }

    function closeLock() {
        resetLockState();
        lockActive = false;
    }

    function startLogAnimation() {
        logStep = 0;
        logTimer.start();
    }

    onVisibleChanged: {
        if (visible)
            lockButton.forceActiveFocus();
        else
            resetLockState();
    }
    WlrLayershell.keyboardFocus: lockActive
    screen: screen
    visible: lockActive
    color: Colors.blackx80
    // WlrLayershell.layer: WlrLayer.Bottom
    WlrLayershell.layer: WlrLayer.Overlay
    implicitWidth: 1366
    implicitHeight: 768

    Timer {
        id: logTimer

        interval: 200
        repeat: lockActive
        running: false
        onTriggered: {
            if (logStep < totalLogs - 1) {
                logStep += 1;
                progressValue = Math.floor((logStep / (totalLogs - 1)) * 100);
                logFlick.contentY = logFlick.contentHeight;
            } else {
                progressValue = 100;
                logTimer.stop();
                root.lockActive = false;
            }
        }
    }

    PamContext {
        id: passwd

        config: "passwd"
        configDirectory: Quickshell.shellDir + "/services/pam.d"
        onResponseRequiredChanged: {
            if (responseRequired) {
                respond(passwordField.text);
                passwordField.text = "";
            }
        }
        onCompleted: (res) => {
            if (res === PamResult.Success)
                startLogAnimation();
            else
                passwordField.forceActiveFocus();
        }
    }

    IpcHandler {
        function toggle() {
            toggleLock();
        }

        target: "lockscreen"
    }

    Rectangle {
        Layout.fillWidth: true
        Layout.fillHeight: true
        color: Colors.blackx30
        anchors.fill: parent

        SyntaxHack {
            z: 1
            stateActive: lockActive
        }

        Rectangle {
            z: 3
            color: Colors.blackx40
            width: root.panelWidth
            height: root.panelHeight
        }

        Rectangle {
            z: 4
            anchors.top: parent.top
            anchors.topMargin: 25
            anchors.left: parent.left
            color: "transparent"
            width: root.panelWidth
            height: 45

            LockHeader {
            }

        }

        Rectangle {
            id: content

            z: 3
            anchors.top: parent.top
            anchors.topMargin: 120
            anchors.horizontalCenter: parent.horizontalCenter
            color: "transparent"
            width: 1100
            height: 560

            Rectangle {
                width: 1100
                height: 560
                color: "transparent"

                ColumnLayout {
                    width: 1100
                    height: 60
                    spacing: 2

                    GridLayout {
                        columns: 5
                        rowSpacing: 0
                        columnSpacing: 0

                        ColumnLayout {
                            Layout.preferredWidth: 14
                            Layout.preferredHeight: 60
                            spacing: 0

                            Rectangle {
                                Layout.preferredWidth: 14
                                Layout.preferredHeight: 60
                                color: "transparent"
                            }

                        }

                        ColumnLayout {
                            Layout.preferredWidth: 410
                            Layout.preferredHeight: 60
                            spacing: 0

                            GridLayout {
                                columns: 1
                                rows: 2
                                rowSpacing: 0
                                columnSpacing: 0

                                Rectangle {
                                    Layout.preferredWidth: 410
                                    Layout.preferredHeight: 40
                                    color: "transparent"

                                    RowLayout {
                                        spacing: 70
                                        anchors.verticalCenter: parent.verticalCenter

                                        Rajdhani {
                                            text: "Sequence initialising proccess"
                                            fontWeight: "bold"
                                            uppercase: true
                                            size: Texts.xl
                                        }

                                        Rectangle {
                                            Layout.preferredWidth: 60
                                            Layout.preferredHeight: 30
                                            border.color: Colors.redx40
                                            color: "transparent"
                                            radius: 2

                                            Rajdhani {
                                                text: progressValue + "%"
                                                anchors.centerIn: parent
                                                fontWeight: "bold"
                                                uppercase: true
                                                size: Texts.lg
                                            }

                                        }

                                    }

                                }

                                Rectangle {
                                    id: progressBarBg

                                    Layout.preferredWidth: 410
                                    Layout.preferredHeight: 10
                                    color: Colors.redx30
                                    border.color: Colors.redx10
                                    radius: 2

                                    Rectangle {
                                        id: progressBarFill

                                        height: parent.height
                                        width: parent.width * (progressValue / 100)
                                        color: Colors.redx80
                                        radius: 2
                                        layer.enabled: true
                                        layer.smooth: true

                                        Behavior on width {
                                            NumberAnimation {
                                                duration: 300
                                                easing.type: Easing.InOutQuad
                                            }

                                        }

                                        layer.effect: DropShadow {
                                            source: progressBarFill
                                            horizontalOffset: 0
                                            verticalOffset: 0
                                            samples: 5
                                            radius: 5
                                            color: Colors.redx10
                                        }

                                    }

                                }

                            }

                        }

                        ColumnLayout {
                            Layout.preferredWidth: 25
                            Layout.preferredHeight: 60
                            spacing: 0

                            Rectangle {
                                Layout.preferredWidth: 25
                                Layout.preferredHeight: 60
                                color: "transparent"
                            }

                        }

                        ColumnLayout {
                            Layout.preferredWidth: 660
                            Layout.preferredHeight: 60
                            spacing: 0

                            Rectangle {
                                //input
                                // border.color: Colors.redx80

                                Layout.preferredWidth: 660
                                Layout.preferredHeight: 60
                                color: "transparent"

                                Rectangle {
                                    z: 1
                                    anchors.verticalCenter: parent.verticalCenter
                                    color: "transparent"
                                    width: 295
                                    border.color: passwordField.activeFocus ? Colors.redx80 : Colors.redx30
                                    height: 50

                                    // Kotak karakter
                                    RowLayout {
                                        anchors.left: parent.left
                                        anchors.leftMargin: 10
                                        anchors.top: parent.top
                                        anchors.topMargin: 5
                                        anchors.bottom: parent.bottom
                                        anchors.bottomMargin: 5
                                        spacing: 4

                                        Repeater {
                                            model: 10

                                            Rectangle {
                                                width: 24
                                                height: 24
                                                radius: 4
                                                color: "transparent"

                                                Shape {
                                                    width: 24
                                                    height: 24

                                                    ShapePath {
                                                        id: bgShape

                                                        property real r: 4 // 🔥 radius

                                                        strokeWidth: 2
                                                        strokeColor: Colors.redx10
                                                        fillColor: "transparent"
                                                        strokeStyle: ShapePath.DashLine
                                                        dashPattern: [1, 3]
                                                        startX: bgShape.r
                                                        startY: 0

                                                        // Top line
                                                        PathLine {
                                                            x: width - bgShape.r
                                                            y: 0
                                                        }

                                                        // Top-right corner
                                                        PathArc {
                                                            x: width
                                                            y: bgShape.r
                                                            radiusX: bgShape.r
                                                            radiusY: bgShape.r
                                                        }

                                                        // Right line
                                                        PathLine {
                                                            x: width
                                                            y: height - bgShape.r
                                                        }

                                                        // Bottom-right corner
                                                        PathArc {
                                                            x: width - bgShape.r
                                                            y: height
                                                            radiusX: bgShape.r
                                                            radiusY: bgShape.r
                                                        }

                                                        // Bottom line
                                                        PathLine {
                                                            x: bgShape.r
                                                            y: height
                                                        }

                                                        // Bottom-left corner
                                                        PathArc {
                                                            x: 0
                                                            y: height - bgShape.r
                                                            radiusX: bgShape.r
                                                            radiusY: bgShape.r
                                                        }

                                                        // Left line
                                                        PathLine {
                                                            x: 0
                                                            y: bgShape.r
                                                        }

                                                        // Top-left corner
                                                        PathArc {
                                                            x: bgShape.r
                                                            y: 0
                                                            radiusX: bgShape.r
                                                            radiusY: bgShape.r
                                                        }

                                                    }

                                                }

                                            }

                                        }

                                    }

                                }

                                Rectangle {
                                    z: 2
                                    anchors.verticalCenter: parent.verticalCenter
                                    color: "transparent"
                                    width: 295
                                    border.color: passwordField.activeFocus ? Colors.redx80 : Colors.redx30
                                    height: 50

                                    // Kotak karakter
                                    RowLayout {
                                        anchors.left: parent.left
                                        anchors.leftMargin: 10
                                        anchors.top: parent.top
                                        anchors.topMargin: 5
                                        anchors.bottom: parent.bottom
                                        anchors.bottomMargin: 5
                                        spacing: 4

                                        Repeater {
                                            model: passwordField.text.length

                                            Rectangle {
                                                id: enygGlitch

                                                property var enygCode: ["2", "9", "6", "1", "A", "H", "9", "H", "K", "W", "G", "N", "M", "D", "0", "W", "T", "Z", "L", "Y", "U", "7"]
                                                property int enygIndex: 0

                                                width: 24
                                                height: 24
                                                border.width: 2
                                                border.color: Colors.redx80
                                                radius: 4
                                                color: "transparent"

                                                Timer {
                                                    interval: 100
                                                    repeat: true
                                                    running: passwordField.text.length > 0
                                                    onTriggered: {
                                                        enygIndex = Math.floor(Math.random() * enygCode.length);
                                                    }
                                                }

                                                TextGlitcher {
                                                    anchors.centerIn: parent
                                                    displayText: enygCode[enygIndex]
                                                    runGlitch: passwordField.text.length > 0
                                                    displaySize: Texts.base
                                                    glitchWight: "medium"
                                                    flicker: 1
                                                }

                                            }

                                        }

                                    }

                                    TextInput {
                                        id: passwordField

                                        width: parent.width
                                        height: parent.height
                                        echoMode: TextInput.Password
                                        color: "transparent"
                                        font.pixelSize: 2
                                        focus: false
                                        horizontalAlignment: Text.AlignHCenter
                                        onActiveFocusChanged: {
                                            if (!activeFocus)
                                                forceActiveFocus();

                                        }
                                        Keys.onEscapePressed: {
                                            passwordField.text = "";
                                            root.shakeOffset = 10;
                                            lockButton.forceActiveFocus();
                                        }
                                        Keys.onReturnPressed: passwd.start()
                                    }

                                }

                            }

                        }

                    }

                    GridLayout {
                        columns: 4
                        rowSpacing: 0
                        columnSpacing: 0

                        ColumnLayout {
                            Layout.preferredWidth: 14
                            Layout.preferredHeight: 510
                        }

                        ColumnLayout {
                            Layout.preferredWidth: 410
                            Layout.preferredHeight: 510
                            spacing: 0

                            GridLayout {
                                columns: 1
                                rows: 6
                                rowSpacing: 0
                                columnSpacing: 0

                                ColumnLayout {
                                    Layout.preferredWidth: 410
                                    Layout.preferredHeight: 25
                                    spacing: 0
                                }

                                ColumnLayout {
                                    Layout.preferredWidth: 410
                                    Layout.preferredHeight: 25
                                    spacing: 5

                                    Rectangle {
                                        Layout.preferredWidth: 410
                                        Layout.preferredHeight: 25
                                        color: "transparent"

                                        Shape {
                                            id: topShape

                                            z: 1
                                            width: 410
                                            height: 25

                                            ShapePath {
                                                strokeWidth: 0
                                                fillColor: Colors.grey_mint_junglex
                                                startX: 0.25 * topShape.width
                                                startY: 0

                                                PathLine {
                                                    x: topShape.width
                                                    y: 0
                                                }

                                                PathLine {
                                                    x: topShape.width
                                                    y: topShape.height
                                                }

                                                PathLine {
                                                    x: 0
                                                    y: topShape.height
                                                }

                                                PathLine {
                                                    x: 0
                                                    y: 0.21 * topShape.height
                                                }

                                                PathLine {
                                                    x: 0.02 * topShape.width
                                                    y: 0
                                                }

                                            }

                                        }

                                        RowLayout {
                                            z: 2
                                            spacing: 20
                                            Layout.preferredWidth: 410
                                            Layout.preferredHeight: 25

                                            Rectangle {
                                                Layout.preferredWidth: 220
                                                Layout.preferredHeight: 25
                                                color: "transparent"

                                                RowLayout {
                                                    spacing: 5

                                                    Item {
                                                        width: 5
                                                    }

                                                    SeqIcon {
                                                        icoColor: Colors.darkredx
                                                    }

                                                    Rajdhani {
                                                        z: 2
                                                        text: "sequence"
                                                        fontWeight: "bold"
                                                        uppercase: true
                                                        pl: 20
                                                        pt: 3
                                                        size: Texts.base
                                                        color: Colors.blackx
                                                    }

                                                }

                                            }

                                            Rectangle {
                                                Layout.preferredWidth: 80
                                                Layout.preferredHeight: 25
                                                color: "transparent"

                                                Rajdhani {
                                                    text: "mkodel line          100101"
                                                    size: Texts.xxxs
                                                    uppercase: true
                                                    fontWeight: "bold"
                                                    color: Colors.redx
                                                    anchors.verticalCenter: parent.verticalCenter
                                                }

                                            }

                                            Rectangle {
                                                Layout.preferredWidth: 70
                                                Layout.preferredHeight: 25
                                                color: "transparent"

                                                ImageInfoIcon {
                                                    anchors.verticalCenter: parent.verticalCenter
                                                    size: 4
                                                    colSpace: -2
                                                }

                                            }

                                        }

                                    }

                                }

                                ColumnLayout {
                                    Layout.preferredWidth: 410
                                    Layout.preferredHeight: 210
                                    spacing: 0

                                    Rectangle {
                                        Layout.preferredWidth: 410
                                        Layout.preferredHeight: 225
                                        color: Colors.redx30
                                        border.color: Colors.redx80

                                        Rectangle {
                                            anchors.bottom: parent.bottom
                                            anchors.right: parent.right
                                            width: 15
                                            height: 15
                                            color: "transparent"

                                            Shape {
                                                id: decosxxxxx

                                                width: 15
                                                height: 15

                                                ShapePath {
                                                    strokeWidth: 0
                                                    fillColor: Colors.grey_mint_junglex
                                                    startX: decosxxxxx.width
                                                    startY: 0

                                                    PathLine {
                                                        x: 0
                                                        y: decosxxxxx.height
                                                    }

                                                    PathLine {
                                                        x: decosxxxxx.width
                                                        y: decosxxxxx.height
                                                    }

                                                    PathLine {
                                                        x: decosxxxxx.width
                                                        y: 0
                                                    }

                                                }

                                            }

                                        }

                                        Flickable {
                                            id: logFlick

                                            anchors.fill: parent
                                            contentHeight: logColumn.height
                                            clip: true
                                            interactive: false // biar user gak scroll manual

                                            Column {
                                                id: logColumn

                                                width: parent.width
                                                spacing: 2

                                                Repeater {
                                                    model: totalLogs

                                                    Rajdhani {
                                                        fontWeight: "bold"
                                                        uppercase: true
                                                        size: Texts.xs
                                                        color: Colors.grey_mint_junglex
                                                        visible: index <= logStep
                                                        text: {
                                                            switch (index) {
                                                            case 0:
                                                                return "[root@void]# init :: access_layer=0x00";
                                                            case 1:
                                                                return "[svc:pam_subprocess] >> spawning auth daemon...";
                                                            case 2:
                                                                return "[auth] :: target_user => " + username + " :: initializing session...";
                                                            case 3:
                                                                return "[pam] >> credential request :: type=password :: awaiting input...";
                                                            case 4:
                                                                return "[io] << response_flag=0x0 :: error=0 :: prompt_required=1";
                                                            case 5:
                                                                return "[auth] >> credential payload received :: validating hash...";
                                                            case 6:
                                                                return "[auth] :: status=SUCCESS :: privilege escalation granted";
                                                            case 7:
                                                                return "[system] >> sequence_complete :: entering user space...";
                                                            case 8:
                                                                return "[kernel] :: loading user environment :: /home/" + username;
                                                            case 9:
                                                                return "[session] >> initializing wm :: hyprland :: status=OK";
                                                            case 10:
                                                                return "[quickshell] :: ui_layer=greed :: render=online";
                                                            case 11:
                                                                return "[system] >> handshake complete :: welcome back, " + username;
                                                            case 12:
                                                                return "[net] >> scanning interfaces :: lo eth0 wlan0";
                                                            case 13:
                                                                return "[sec] >> applying sandbox policies :: status=ENFORCED";
                                                            case 14:
                                                                return "[gpu] >> initializing renderer :: opengl/wayland";
                                                            case 15:
                                                                return "[daemon] >> all services online :: system stable";
                                                            default:
                                                                return "";
                                                            }
                                                        }
                                                    }

                                                }

                                            }

                                        }

                                    }

                                }

                                ColumnLayout {
                                    Layout.preferredWidth: 410
                                    Layout.preferredHeight: 100
                                    spacing: 0

                                    Rectangle {
                                        Layout.preferredWidth: 410
                                        Layout.preferredHeight: 100
                                        color: "transparent"

                                        RowLayout {
                                            z: 2
                                            spacing: 25
                                            Layout.preferredWidth: 410
                                            Layout.preferredHeight: 25

                                            Item {
                                                width: 220
                                            }

                                            Rectangle {
                                                Layout.preferredWidth: 80
                                                Layout.preferredHeight: 25
                                                color: "transparent"

                                                Rajdhani {
                                                    text: "mkodel line          100101"
                                                    size: Texts.xxxs
                                                    uppercase: true
                                                    fontWeight: "bold"
                                                    color: Colors.redx
                                                    anchors.verticalCenter: parent.verticalCenter
                                                }

                                            }

                                            Rectangle {
                                                Layout.preferredWidth: 70
                                                Layout.preferredHeight: 25
                                                color: "transparent"

                                                ImageInfoIcon {
                                                    anchors.verticalCenter: parent.verticalCenter
                                                    size: 4
                                                    colSpace: -2
                                                }

                                            }

                                        }

                                        Rajdhani {
                                            text: {
                                                if (progressValue === 0)
                                                    return "root access";
                                                else if (progressValue === 100)
                                                    return "all sequence complete.";
                                                else
                                                    return "sequence processing.......";
                                            }
                                            z: 2
                                            fontWeight: "bold"
                                            uppercase: true
                                            anchors.centerIn: parent
                                            size: Texts.base
                                            color: Colors.blackx
                                        }

                                        Shape {
                                            id: bottomShape

                                            z: 1
                                            width: 410
                                            height: 100

                                            ShapePath {
                                                strokeWidth: 0
                                                fillColor: Colors.grey_mint_junglex
                                                startX: 0
                                                startY: 0

                                                PathLine {
                                                    x: bottomShape.width
                                                    y: 0
                                                }

                                                PathLine {
                                                    x: bottomShape.width
                                                    y: 0.91 * bottomShape.height
                                                }

                                                PathLine {
                                                    x: 0.97 * bottomShape.width
                                                    y: bottomShape.height
                                                }

                                                PathLine {
                                                    x: 0
                                                    y: bottomShape.height
                                                }

                                                PathLine {
                                                    x: 0
                                                    y: 0
                                                }

                                            }

                                        }

                                    }

                                }

                                ColumnLayout {
                                    Layout.preferredWidth: 410
                                    Layout.preferredHeight: 135
                                    spacing: 2

                                    Rectangle {
                                        Layout.preferredWidth: 410
                                        Layout.preferredHeight: 135
                                        color: "transparent"

                                        CustomGlitches {
                                            anchors.topMargin: 2
                                            anchors.top: parent.top
                                        }

                                    }

                                }

                            }

                        }

                        ColumnLayout {
                            Layout.preferredWidth: 25
                            Layout.preferredHeight: 510
                        }

                        ColumnLayout {
                            Layout.preferredWidth: 660
                            Layout.preferredHeight: 510
                            spacing: 0

                            Rectangle {
                                Layout.alignment: Qt.AlignTop
                                Layout.preferredWidth: 660
                                Layout.preferredHeight: 510
                                color: "transparent"

                                ColumnLayout {
                                    Layout.preferredWidth: 660
                                    Layout.preferredHeight: 510
                                    spacing: 0

                                    Rectangle {
                                        Layout.preferredWidth: 660
                                        Layout.preferredHeight: 25
                                        color: "transparent"
                                    }

                                    Rectangle {
                                        id: topShapeBrdrP

                                        Layout.alignment: Qt.AlignTop | Qt.AlignRight
                                        Layout.preferredWidth: 659
                                        Layout.preferredHeight: 25
                                        color: "transparent"

                                        Shape {
                                            id: topShapeBrdr

                                            z: 1
                                            width: topShapeBrdrP.Layout.preferredWidth
                                            height: topShapeBrdrP.Layout.preferredHeight

                                            ShapePath {
                                                strokeWidth: 1
                                                strokeColor: Colors.redx80
                                                fillColor: "transparent"
                                                startX: 0.01 * topShapeBrdr.width
                                                startY: 0

                                                PathLine {
                                                    x: topShapeBrdr.width
                                                    y: 0
                                                }

                                                PathLine {
                                                    x: topShapeBrdr.width
                                                    y: topShapeBrdr.height
                                                }

                                                PathLine {
                                                    x: 0
                                                    y: topShapeBrdr.height
                                                }

                                                PathLine {
                                                    x: 0
                                                    y: 0.16 * topShapeBrdr.height
                                                }

                                                PathLine {
                                                    x: 0.01 * topShapeBrdr.width
                                                    y: 0
                                                }

                                            }

                                        }

                                        RowLayout {
                                            z: 2
                                            spacing: 20
                                            Layout.preferredWidth: 660
                                            Layout.preferredHeight: 25

                                            Rectangle {
                                                width: 420
                                            }

                                            Rectangle {
                                                Layout.preferredWidth: 80
                                                Layout.preferredHeight: 25
                                                color: "transparent"

                                                Rajdhani {
                                                    text: "mkodel line          100101"
                                                    size: Texts.xxxs
                                                    uppercase: true
                                                    fontWeight: "bold"
                                                    color: Colors.redx
                                                    anchors.verticalCenter: parent.verticalCenter
                                                }

                                            }

                                            Rectangle {
                                                Layout.preferredWidth: 70
                                                Layout.preferredHeight: 25
                                                color: "transparent"

                                                ImageInfoIcon {
                                                    anchors.verticalCenter: parent.verticalCenter
                                                    size: 4
                                                    colSpace: -2
                                                }

                                            }

                                        }

                                    }

                                    Rectangle {
                                        Layout.preferredWidth: 660
                                        Layout.preferredHeight: 300
                                        color: "transparent"
                                        border.color: Colors.redx80

                                        Image {
                                            z: 1
                                            anchors.centerIn: parent
                                            width: 300
                                            height: 300
                                            opacity: 0.15
                                            source: "../assets/images/lock-user.png"
                                            fillMode: Image.PreserveAspectFit
                                        }

                                        ColumnLayout {
                                            z: 2
                                            spacing: 0
                                            anchors.centerIn: parent

                                            TextGlitcher {
                                                displaySize: Texts.xl
                                                displayText: root.username
                                                //displayText: "mrngstr666"
                                                runGlitch: lockActive
                                            }

                                            TextGlitcher {
                                                displaySize: Texts.xxl
                                                displayText: "SCREEN HAS BEEN LOCKED"
                                                runGlitch: lockActive
                                            }

                                            LockButton {
                                                id: lockButton

                                                focus: true
                                                onUnlock: {
                                                    root.focusPassword();
                                                }

                                                LockAction {
                                                    command: "systemctl poweroff"
                                                    keybind: Qt.Key_K
                                                    text: "Shutdown"
                                                }

                                                LockAction {
                                                    command: "systemctl reboot"
                                                    keybind: Qt.Key_R
                                                    text: "Reboot"
                                                }

                                            }

                                        }

                                    }

                                    RowLayout {
                                        z: 2
                                        spacing: 20
                                        Layout.preferredWidth: 660
                                        Layout.preferredHeight: 25

                                        Rectangle {
                                            Layout.preferredWidth: 420
                                            Layout.preferredHeight: 25
                                            color: "transparent"

                                            CustomGlitches {
                                            }

                                        }

                                        Rectangle {
                                            Layout.preferredWidth: 80
                                            Layout.preferredHeight: 25
                                            color: "transparent"

                                            Rajdhani {
                                                text: "mkodel line          100101"
                                                size: Texts.xxxs
                                                uppercase: true
                                                fontWeight: "bold"
                                                color: Colors.redx
                                                anchors.verticalCenter: parent.verticalCenter
                                            }

                                        }

                                        Rectangle {
                                            Layout.preferredWidth: 70
                                            Layout.preferredHeight: 25
                                            color: "transparent"

                                            ImageInfoIcon {
                                                anchors.verticalCenter: parent.verticalCenter
                                                size: 4
                                                colSpace: -2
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

        Rectangle {
            //decor
            z: 1
            anchors.top: parent.top
            anchors.topMargin: 120
            color: Colors.redx40
            width: root.panelWidth
            height: 60
        }

        Rectangle {
            //decor
            z: 1
            anchors.top: parent.top
            anchors.topMargin: 120
            anchors.horizontalCenter: parent.horizontalCenter
            color: "transparent"
            width: 1195
            height: 60
            border.color: Colors.redx
        }

        Rectangle {
            z: 2
            anchors.topMargin: 5
            anchors.fill: parent
            color: "transparent"
            width: root.panelWidth
            height: root.panelHeight

            LockFrame {
            }

        }

    }

}
