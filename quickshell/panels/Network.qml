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
import qs.components.fills
import qs.components.icons
import qs.components.presets
import qs.components.sliders
import qs.components.styles
import qs.components.texts
import qs.components.toggles
import qs.scripts
import qs.services
import qs.states

PanelWindow {
    id: root

    property string cachedDevice: ""
    property string cachedDriver: ""
    property bool anyPanelActive: NetworkState.networkActive
    required property var screen
    property real panelWidth: 700
    property real panelHeight: 470
    property real contentWidth: 670
    property real shakeOffset: 0
    property real pasPopX: 0

    WlrLayershell.keyboardFocus: anyPanelActive
    screen: screen
    visible: anyPanelActive
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Top
    implicitWidth: 1366
    implicitHeight: 768
    onAnyPanelActiveChanged: {
        if (anyPanelActive)
            openAnim.start();
        else
            closeAnim.start();
    }

    Connections {
        function onConnectionFailed(ssid) {
            console.log("Failed to connect:", ssid);
        }

        target: Network
    }

    SoundEffect {
        id: hoverSound

        source: "../assets/fx/hover.wav"
    }

    IpcHandler {
        function toggle() {
            NetworkState.toggleNetwork();
        }

        target: "network"
    }

    SequentialAnimation {
        id: openAnim

        onStopped: {
            shakeAnim.start();
        }

        PropertyAnimation {
            target: contentWrap
            property: "Layout.preferredWidth"
            to: root.contentWidth
            duration: 250
            easing.type: Easing.OutCubic
        }

    }

    SequentialAnimation {
        id: closeAnim

        onStopped: {
            NetworkState.closeNetwork();
        }

        PropertyAnimation {
            target: contentWrap
            property: "Layout.preferredWidth"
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

    SequentialAnimation {
        id: openPassAnim

        PropertyAnimation {
            target: root
            property: "pasPopX"
            from: 0
            to: 323
            duration: 200
            easing.type: Easing.OutCubic
        }

    }

    SequentialAnimation {
        id: closePassAnim

        onStopped: passwordDlg.close()

        PropertyAnimation {
            target: root
            property: "pasPopX"
            from: 323
            to: 0
            duration: 200
            easing.type: Easing.InCubic
        }

    }

    FocusScope {
        anchors.fill: parent
        focus: true
        Keys.onPressed: (event) => {
            if (!anyPanelActive)
                return ;

            if (event.key === Qt.Key_Escape && !closeAnim.running) {
                closeAnim.start();
                event.accepted = true;
            }
        }

        RowLayout {
            id: contentLayout

            anchors.top: parent.top
            anchors.right: parent.right
            anchors.bottomMargin: 0
            anchors.rightMargin: 0 + root.shakeOffset
            anchors.centerIn: parent
            spacing: 0

            NetLeftBracket {
                boxWidth: 10
                boxHeight: 350
                bgColor: Colors.redx80
                borderColor: "transparent"
                borderWidth: 0
                Layout.alignment: Qt.AlignBottom
            }

            Rectangle {
                id: contentWrap

                Layout.preferredWidth: 0
                height: root.panelHeight
                color: Colors.blackx80
                border.color: Colors.redx80
                clip: true
                layer.enabled: true
                layer.smooth: true

                RowLayout {
                    spacing: 0

                    Rectangle {
                        width: 4
                        height: 470
                        color: "transparent"
                    }

                    Rectangle {
                        id: netMain

                        width: 440
                        height: 470
                        color: "transparent"

                        ColumnLayout {
                            spacing: 2
                            Layout.fillWidth: true

                            Rectangle {
                                height: 4
                            }

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 0

                                Orbitron {
                                    text: "panel"
                                    size: Texts.xxxs
                                    color: Colors.redx40
                                    fontWeight: "semibold"
                                    uppercase: true
                                }

                                FillX {
                                }

                                Orbitron {
                                    text: "network"
                                    size: Texts.xxxs
                                    color: Colors.redx40
                                    fontWeight: "semibold"
                                    uppercase: true
                                }

                            }

                            BorderXRed40GridLong {
                            }

                            Rectangle {
                                height: 4
                            }

                            BorderXRed40GridLong {
                            }

                            RowLayout {
                                spacing: 4
                                Layout.fillWidth: true

                                Rajdhani {
                                    text: "Network Manager"
                                    size: Texts.base
                                    color: Colors.redx40
                                    fontWeight: "bold"
                                }

                                FillX {
                                }

                                Rajdhani {
                                    text: Network.wifiEnabled ? "ON" : "OFF"
                                    size: Texts.xs
                                    pr: 3
                                    color: Colors.redx
                                }

                                ToggleSwitch {
                                    checked: Network.wifiEnabled
                                    onToggled: {
                                        if (Network.wifiEnabled) {
                                            Network.enableWifi(true);
                                            Network.rescanWifi();
                                        } else {
                                            Network.enableWifi(false);
                                        }
                                    }
                                }

                            }

                            BorderXRed40GridLong {
                            }

                            Rectangle {
                                color: "transparent"
                                width: netMain.width
                                height: 55
                                clip: true

                                Column {
                                    id: ethCol

                                    width: parent.width
                                    spacing: 5
                                    anchors.fill: parent

                                    Rajdhani {
                                        text: "Ethernet"
                                        size: Texts.sm
                                        color: Colors.greyx
                                        fontWeight: "medium"
                                    }

                                    Rectangle {
                                        width: netMain.width
                                        height: 36
                                        color: "transparent"
                                        border.color: Colors.redx40

                                        RowLayout {
                                            id: netBUttonHover

                                            z: 0
                                            opacity: 1
                                            anchors.fill: parent
                                            anchors.leftMargin: 4

                                            Rectangle {
                                                height: 8
                                                width: 250
                                                Layout.alignment: Qt.AlignVCenter

                                                gradient: Gradient {
                                                    orientation: Gradient.Horizontal

                                                    GradientStop {
                                                        position: 0
                                                        color: "transparent"
                                                    }

                                                    GradientStop {
                                                        position: 0.5
                                                        color: Colors.greyx10
                                                    }

                                                    GradientStop {
                                                        position: 1
                                                        color: "transparent"
                                                    }

                                                }

                                            }

                                        }

                                        RowLayout {
                                            z: 1
                                            anchors.verticalCenter: parent.verticalCenter
                                            anchors.fill: parent
                                            anchors.margins: 4
                                            spacing: 8

                                            Rajdhani {
                                                id: ethInd

                                                text: Network.activeEthernet ? Network.activeEthernet.interface : "No ethernet"
                                                size: Texts.sm
                                                color: Colors.greyx
                                                layer.enabled: true
                                                layer.smooth: true

                                                layer.effect: DropShadow {
                                                    samples: 17
                                                    source: ethInd
                                                    horizontalOffset: 0
                                                    verticalOffset: 0
                                                    radius: 10
                                                    color: Colors.greyx70
                                                }

                                            }

                                            FillX {
                                            }

                                            Rajdhani {
                                                text: Network.activeEthernet ? "ON" : "OFF"
                                                size: Texts.xs
                                                color: Colors.redx
                                            }

                                            ToggleSwitch {
                                                checked: Network.activeEthernet !== null
                                                onToggled: function(checked) {
                                                    const d = Network.ethernetDevices[0];
                                                    if (!d)
                                                        return ;

                                                    if (checked)
                                                        Network.connectEthernet(d.connection, d.interface);
                                                    else
                                                        Network.disconnectEthernet(d.connection);
                                                }
                                            }

                                        }

                                    }

                                }

                            }

                            BorderXRed40GridLong {
                            }

                            Rectangle {
                                color: "transparent"
                                width: netMain.width
                                height: 230
                                clip: true

                                Column {
                                    id: wLanCol

                                    width: parent.width
                                    spacing: 5
                                    anchors.fill: parent

                                    Rajdhani {
                                        text: "WLan"
                                        size: Texts.sm
                                        color: Colors.greyx
                                        fontWeight: "medium"
                                    }

                                    Repeater {
                                        model: Network.networks

                                        Rectangle {
                                            property bool hovered: hoverArea.containsMouse

                                            width: netMain.width
                                            height: 36
                                            color: modelData.active ? "transparent" : "transparent"
                                            border.color: Colors.redx40

                                            RowLayout {
                                                id: netBUttonHover

                                                z: 0
                                                opacity: hovered ? 1 : 0
                                                anchors.fill: parent
                                                anchors.leftMargin: 4

                                                Rectangle {
                                                    height: 8
                                                    width: 250
                                                    Layout.alignment: Qt.AlignVCenter

                                                    gradient: Gradient {
                                                        orientation: Gradient.Horizontal

                                                        GradientStop {
                                                            position: 0
                                                            color: "transparent"
                                                        }

                                                        GradientStop {
                                                            position: 0.5
                                                            color: Colors.greyx10
                                                        }

                                                        GradientStop {
                                                            position: 1
                                                            color: "transparent"
                                                        }

                                                    }

                                                }

                                            }

                                            RowLayout {
                                                z: 1
                                                // SSID + Security
                                                anchors.verticalCenter: parent.verticalCenter
                                                anchors.fill: parent
                                                anchors.margins: 4
                                                spacing: 8

                                                Rajdhani {
                                                    id: wlanItem

                                                    text: modelData.ssid
                                                    size: Texts.sm
                                                    color: hovered ? Colors.greyx : modelData.active ? Colors.greyx : Colors.redx
                                                    layer.enabled: true
                                                    layer.smooth: true

                                                    layer.effect: DropShadow {
                                                        samples: 17
                                                        source: wlanItem
                                                        horizontalOffset: 0
                                                        verticalOffset: 0
                                                        radius: 10
                                                        color: hovered ? Colors.greyx70 : modelData.active ? Colors.greyx70 : Colors.redx70
                                                    }

                                                }

                                                // Signal
                                                Rajdhani {
                                                    id: wlanSig

                                                    layer.enabled: true
                                                    layer.smooth: true
                                                    text: modelData.strength + "%"
                                                    size: Texts.xs
                                                    color: hovered ? Colors.greyx : modelData.active ? Colors.orangex : Colors.yellow_goldx

                                                    layer.effect: DropShadow {
                                                        samples: 17
                                                        source: wlanSig
                                                        horizontalOffset: 0
                                                        verticalOffset: 0
                                                        radius: 10
                                                        color: hovered ? Colors.greyx70 : modelData.active ? Colors.greyx70 : Colors.redx70
                                                    }

                                                }

                                                Rajdhani {
                                                    id: wlanSec

                                                    text: modelData.isSecure ? "Secured" : "Open"
                                                    size: Texts.xs
                                                    color: hovered ? Colors.greyx : modelData.active ? Colors.orangex : Colors.yellow_goldx
                                                    opacity: 0.7
                                                    layer.enabled: true
                                                    layer.smooth: true

                                                    layer.effect: DropShadow {
                                                        samples: 17
                                                        source: wlanSec
                                                        horizontalOffset: 0
                                                        verticalOffset: 0
                                                        radius: 10
                                                        color: hovered ? Colors.greyx70 : modelData.active ? Colors.greyx70 : Colors.redx70
                                                    }

                                                }

                                                FillX {
                                                }

                                                Rajdhani {
                                                    id: wlanStat

                                                    text: modelData.active ? "ON" : "OFF"
                                                    size: Texts.xs
                                                    color: modelData.active ? Colors.greyx : Colors.redx
                                                    layer.enabled: true
                                                    layer.smooth: true

                                                    layer.effect: DropShadow {
                                                        samples: 17
                                                        source: wlanStat
                                                        horizontalOffset: 0
                                                        verticalOffset: 0
                                                        radius: 10
                                                        color: modelData.active ? Colors.greyx70 : Colors.redx70
                                                    }

                                                }

                                                ToggleSwitch {
                                                    checked: modelData.active
                                                    onToggled: function(checked) {
                                                        // 🔴 OFF → disconnect
                                                        if (!checked) {
                                                            Network.disconnectFromNetwork();
                                                            return ;
                                                        }
                                                        // 🟢 ON → connect
                                                        if (!modelData.isSecure) {
                                                            Network.connectToNetwork(modelData.ssid, "", modelData.bssid, function(_) {
                                                            });
                                                            return ;
                                                        }
                                                        // 🔒 Secure → ask password
                                                        passwordDlg.ssid = modelData.ssid;
                                                        passwordDlg.onAccept = function(password) {
                                                            Network.connectToNetwork(modelData.ssid, password, modelData.bssid, function(_) {
                                                            });
                                                        };
                                                        passwordDlg.open();
                                                        openPassAnim.start();
                                                    }
                                                }

                                            }

                                            MouseArea {
                                                id: hoverArea

                                                hoverEnabled: true
                                                onEntered: hoverSound.play()
                                                anchors.fill: parent
                                                cursorShape: Qt.PointingHandCursor
                                            }

                                        }

                                    }

                                    Popup {
                                        id: passwordDlg

                                        property string ssid: ""
                                        property var onAccept
                                        property var onCancel

                                        modal: true
                                        focus: true
                                        closePolicy: Popup.NoAutoClose
                                        width: 350
                                        height: 180
                                        anchors.centerIn: Overlay.overlay
                                        onOpened: {
                                            root.pasPopX = 0;
                                        }

                                        background: Rectangle {
                                            color: "transparent"
                                        }

                                        contentItem: Rectangle {
                                            width: 350
                                            height: 180
                                            color: "transparent"

                                            Row {
                                                anchors.fill: parent
                                                spacing: 0

                                                Rectangle {
                                                    width: 23
                                                    height: 180
                                                    color: "transparent"

                                                    WinSwitchBracket {
                                                        boxWidth: 23
                                                        boxHeight: 180
                                                        borderWidth: 1
                                                        borderColor: Colors.redx80
                                                        gradStart: Colors.redx40
                                                        gradEnd: Colors.redx70
                                                    }

                                                }

                                                Rectangle {
                                                    //spacer
                                                    width: 2
                                                    height: 180
                                                    color: Colors.blackx
                                                }

                                                Rectangle {
                                                    width: pasPopX
                                                    height: 180
                                                    clip: true
                                                    color: "transparent"

                                                    Rectangle {
                                                        width: 323
                                                        height: 180
                                                        color: "transparent"

                                                        PassPopCell {
                                                            boxWidth: 323
                                                            boxHeight: 180
                                                            bgColor: Colors.blackx80
                                                            borderColor: Colors.redx40
                                                            borderWidth: 1
                                                        }

                                                        Column {
                                                            anchors.fill: parent
                                                            anchors.margins: 4
                                                            spacing: 8

                                                            Rajdhani {
                                                                text: "Breaching " + passwordDlg.ssid
                                                                color: Colors.redx
                                                                uppercase: true
                                                                size: Texts.sm
                                                            }

                                                            Rajdhani {
                                                                text: "Hey Superuser"
                                                                color: Colors.greyx
                                                                size: Texts.sm
                                                            }

                                                            Rajdhani {
                                                                text: "Authentication required to breach this connection."
                                                                color: Colors.greyx
                                                                size: Texts.sm
                                                            }

                                                            Item {
                                                                id: enygGlitch

                                                                property var enygCode: ["2", "9", "6", "1", "A", "H", "9", "H", "K", "W", "G", "N", "M", "D", "0", "W", "T", "Z", "L", "Y", "U", "7"]
                                                                property int enygIndex: 0
                                                                property bool enygRun: passInput.text.length > 0 // 🔥 otomatis aktif saat mulai ngetik

                                                                width: parent.width
                                                                height: 36

                                                                Timer {
                                                                    interval: 100
                                                                    repeat: true
                                                                    running: enygGlitch.enygRun
                                                                    onTriggered: {
                                                                        enygGlitch.enygIndex = (enygGlitch.enygIndex + 1) % enygGlitch.enygCode.length;
                                                                    }
                                                                }

                                                                TextField {
                                                                    id: passInput

                                                                    anchors.fill: parent
                                                                    echoMode: TextInput.Normal
                                                                    text: ""
                                                                    color: "transparent"
                                                                    cursorVisible: false
                                                                    font.pixelSize: 1
                                                                    placeholderText: " "
                                                                    placeholderTextColor: "transparent"
                                                                    selectionColor: "transparent"
                                                                    selectedTextColor: "transparent"

                                                                    background: Rectangle {
                                                                        color: "transparent"
                                                                        border.width: 1
                                                                        border.color: passInput.activeFocus ? Colors.redx40 : Colors.redx30
                                                                    }

                                                                }

                                                                TextGlitcher {
                                                                    displayText: {
                                                                        if (passInput.text.length === 0)
                                                                            return "";

                                                                        var result = "";
                                                                        for (var i = 0; i < passInput.text.length; i++) {
                                                                            result += enygGlitch.enygCode[(enygGlitch.enygIndex + i) % enygGlitch.enygCode.length];
                                                                        }
                                                                        return result;
                                                                    }
                                                                    runGlitch: enygGlitch.enygRun
                                                                    displaySize: Texts.base
                                                                    glitchWight: "medium"
                                                                    flicker: 1
                                                                }

                                                            }

                                                            Row {
                                                                spacing: 10

                                                                CybrButton {
                                                                    text: "abort"
                                                                    onClicked: {
                                                                        closePassAnim.start();
                                                                        //  passwordDlg.close();
                                                                        if (passwordDlg.onCancel)
                                                                            passwordDlg.onCancel();

                                                                    }
                                                                }

                                                                CybrButton {
                                                                    text: "Proceed"
                                                                    onClicked: {
                                                                        closePassAnim.start();
                                                                        // passwordDlg.close();
                                                                        if (passwordDlg.onAccept)
                                                                            passwordDlg.onAccept(passInput.text);

                                                                        passInput.text = "";
                                                                    }
                                                                }

                                                            }

                                                            CustomGlitches {
                                                            }

                                                        }

                                                    }

                                                }

                                                Rectangle {
                                                    width: 2
                                                    anchors.verticalCenter: parent.verticalCenter
                                                    height: 90
                                                    color: "transparent"

                                                    NetLeftBracket {
                                                        rotation: 180
                                                        boxWidth: 2
                                                        boxHeight: 90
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

                            BorderXRed40GridLong {
                            }

                            RowLayout {
                                spacing: 4
                                Layout.fillWidth: true

                                Rajdhani {
                                    text: "VPN"
                                    size: Texts.base
                                    color: Colors.redx40
                                    fontWeight: "bold"
                                }

                                FillX {
                                }

                                Rajdhani {
                                    text: "OFF"
                                    size: Texts.xs
                                    color: Colors.redx
                                }

                                ToggleSwitch {
                                }

                            }

                            BorderXRed40GridLong {
                            }

                            Rectangle {
                                Layout.fillWidth: true
                                height: 20
                                color: "transparent"

                                MouseArea {
                                    anchors.fill: parent
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: {
                                        Network.openConnectionEditor();
                                        NetworkState.toggleNetwork();
                                    }
                                }

                                RowLayout {
                                    spacing: 4
                                    Layout.fillWidth: true

                                    Rajdhani {
                                        text: "TOGGLE CONNECION EDITOR"
                                        size: Texts.base
                                        color: Colors.redx40
                                        fontWeight: "bold"
                                    }

                                }

                            }

                        }

                    }

                    Rectangle {
                        width: 4
                        height: 470
                        color: "transparent"
                    }

                    Rectangle {
                        width: 217
                        height: 470
                        color: "transparent"

                        ColumnLayout {
                            spacing: 2
                            Layout.fillWidth: true

                            Rectangle {
                                height: 4
                            }

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 0

                                Orbitron {
                                    text: "panel"
                                    size: Texts.xxxs
                                    color: Colors.redx40
                                    fontWeight: "semibold"
                                    uppercase: true
                                }

                                FillX {
                                }

                                Orbitron {
                                    text: "interface"
                                    size: Texts.xxxs
                                    color: Colors.redx40
                                    fontWeight: "semibold"
                                    uppercase: true
                                }

                            }

                            BorderXRed40Grid {
                            }

                            Rectangle {
                                height: 4
                            }

                            BorderXRed40Grid {
                            }

                            RowLayout {
                                spacing: 0

                                Rajdhani {
                                    text: "network status"
                                    size: Texts.sm
                                    color: Colors.redx
                                    fontWeight: "medium"
                                    uppercase: true
                                }

                                FillX {
                                }

                                Rajdhani {
                                    text: "Interface "
                                    size: Texts.xs
                                    color: Colors.redx40
                                    fontWeight: "bold"
                                }

                                Rajdhani {
                                    size: Texts.xs
                                    color: Colors.redx40
                                    fontWeight: "bold"
                                    //  text: Network.activeDevice && Network.activeDevice.length ? Network.activeDevice : cachedDevice
                                    text: Network.active ? "wlan0" : (Network.activeEthernet ? "enp3s0" : "cybrnet")
                                }

                            }

                            Rectangle {
                                height: 40
                                width: 217
                                color: "transparent"

                                RowLayout {
                                    spacing: 10

                                    Rectangle {
                                        width: 50
                                        height: 35
                                        color: "transparent"

                                        ColumnLayout {
                                            spacing: 0

                                            Rajdhani {
                                                text: "state"
                                                size: Texts.sm
                                                color: Colors.redx40
                                                fontWeight: "medium"
                                                uppercase: true
                                            }

                                            Rajdhani {
                                                text: (Network.active || Network.activeEthernet) ? "ONLINE" : "OFFLINE"
                                                size: Texts.sm
                                                color: Colors.redx
                                                fontWeight: "medium"
                                                uppercase: true
                                            }

                                        }

                                    }

                                    Rectangle {
                                        width: 100
                                        height: 35
                                        color: "transparent"

                                        ColumnLayout {
                                            spacing: 0
                                            anchors.fill: parent

                                            Rajdhani {
                                                text: "IPv4"
                                                size: Texts.sm
                                                color: Colors.redx40
                                                fontWeight: "medium"
                                            }

                                            Rajdhani {
                                                text: Network.wirelessDeviceDetails ? Network.wirelessDeviceDetails.ipAddress : "N/A"
                                                size: Texts.sm
                                                width: 90
                                                color: Colors.redx
                                                fontWeight: "medium"
                                                uppercase: true
                                            }

                                        }

                                    }

                                    Rectangle {
                                        color: "transparent"
                                        width: 50
                                        height: 35

                                        ColumnLayout {
                                            spacing: 0

                                            Rajdhani {
                                                text: "Ping"
                                                size: Texts.sm
                                                color: Colors.redx40
                                                fontWeight: "medium"
                                                uppercase: true
                                            }

                                            Rajdhani {
                                                text: "— ms"
                                                size: Texts.sm
                                                color: Colors.redx
                                                fontWeight: "medium"
                                            }

                                        }

                                    }

                                }

                            }

                            BorderXRed40Grid {
                            }

                            Rectangle {
                                Layout.preferredWidth: 217
                                height: 40
                                color: "transparent"

                                RowLayout {
                                    spacing: 5

                                    Rectangle {
                                        width: 109
                                        height: 35
                                        color: "transparent"

                                        ColumnLayout {
                                            spacing: 0

                                            Rajdhani {
                                                text: "world view"
                                                size: Texts.sm
                                                color: Colors.redx
                                                fontWeight: "medium"
                                                uppercase: true
                                            }

                                            Rajdhani {
                                                text: "endpoint lat/lon"
                                                size: Texts.xs
                                                color: Colors.redx40
                                                fontWeight: "medium"
                                                uppercase: true
                                            }

                                        }

                                    }

                                    Rectangle {
                                        width: 96
                                        height: 35
                                        color: "transparent"

                                        ColumnLayout {
                                            spacing: 0

                                            Rajdhani {
                                                text: "global net map"
                                                size: Texts.sm
                                                color: Colors.redx40
                                                uppercase: true
                                                fontWeight: "medium"
                                            }

                                            Rajdhani {
                                                text: GeoLocation.ready ? GeoLocation.latitude.toFixed(5) + ", " + GeoLocation.longitude.toFixed(5) : "Locating…"
                                                //text: "48.0989.430945"
                                                size: Texts.xs
                                                color: Colors.redx40
                                                fontWeight: "medium"
                                                uppercase: true
                                            }

                                        }

                                    }

                                }

                            }

                            Rectangle {
                                height: 150
                                width: 217
                                color: "transparent"

                                GeoLocMap {
                                }

                                ColumnLayout {
                                    spacing: 0

                                    Rectangle {
                                        width: 217
                                        height: 17
                                        color: "transparent"
                                    }

                                }

                            }

                            BorderXRed40Grid {
                            }

                            Rectangle {
                                color: "transparent"
                                height: 20
                                width: 217

                                RowLayout {
                                    spacing: 2

                                    Rectangle {
                                        color: "transparent"
                                        width: 100
                                        height: 20

                                        RowLayout {
                                            spacing: 0

                                            Rajdhani {
                                                text: "network trafic"
                                                size: Texts.sm
                                                color: Colors.redx
                                                fontWeight: "medium"
                                                uppercase: true
                                            }

                                        }

                                    }

                                    Rectangle {
                                        id: upDownNet

                                        property var down: Traffic.formatSpeed(Traffic.rxRate)
                                        property var up: Traffic.formatSpeed(Traffic.txRate)

                                        color: "transparent"
                                        width: 110
                                        height: 20
                                        Layout.alignment: Qt.AlignRight

                                        RowLayout {
                                            anchors.fill: parent
                                            spacing: 2

                                            Rajdhani {
                                                Layout.alignment: Qt.AlignRight
                                                text: "Up"
                                                size: Texts.sm
                                                color: Colors.redx40
                                                fontWeight: "medium"
                                                uppercase: true
                                            }

                                            Rajdhani {
                                                text: upDownNet.up.value
                                                Layout.alignment: Qt.AlignRight
                                                size: Texts.sm
                                                color: Colors.redx40
                                                fontWeight: "medium"
                                                uppercase: true
                                            }

                                            Rajdhani {
                                                text: "down"
                                                size: Texts.sm
                                                color: Colors.redx40
                                                Layout.alignment: Qt.AlignRight
                                                fontWeight: "medium"
                                                uppercase: true
                                            }

                                            Rajdhani {
                                                text: upDownNet.down.value
                                                Layout.alignment: Qt.AlignRight
                                                size: Texts.sm
                                                color: Colors.redx40
                                                fontWeight: "medium"
                                                uppercase: true
                                            }

                                        }

                                    }

                                }

                            }

                            Rectangle {
                                height: 20
                                width: 217
                                color: "transparent"

                                RowLayout {
                                    spacing: 2

                                    Rectangle {
                                        color: "transparent"
                                        width: 95
                                        height: 20

                                        RowLayout {
                                            spacing: 0

                                            Rajdhani {
                                                text: "total"
                                                size: Texts.sm
                                                color: Colors.redx40
                                                fontWeight: "medium"
                                                uppercase: true
                                            }

                                        }

                                    }

                                    Rectangle {
                                        id: netCounting

                                        readonly property var outData: Traffic.formatTotal(Traffic.totalTx)
                                        readonly property var inData: Traffic.formatTotal(Traffic.totalRx)

                                        color: "transparent"
                                        width: 120
                                        height: 20
                                        Layout.alignment: Qt.AlignRight

                                        RowLayout {
                                            spacing: 2
                                            anchors.fill: parent

                                            Rajdhani {
                                                text: netCounting.outData.value
                                                size: Texts.sm
                                                Layout.alignment: Qt.AlignRight
                                                color: Colors.redx30
                                                fontWeight: "medium"
                                                uppercase: true
                                            }

                                            Rajdhani {
                                                text: netCounting.outData.unit
                                                size: Texts.sm
                                                color: Colors.redx30
                                                Layout.alignment: Qt.AlignRight
                                                fontWeight: "medium"
                                                uppercase: true
                                            }

                                            Rajdhani {
                                                text: "out,"
                                                size: Texts.sm
                                                color: Colors.redx30
                                                Layout.alignment: Qt.AlignRight
                                                fontWeight: "medium"
                                                uppercase: true
                                            }

                                            Rajdhani {
                                                text: netCounting.inData.value
                                                size: Texts.sm
                                                color: Colors.redx30
                                                Layout.alignment: Qt.AlignRight
                                                fontWeight: "medium"
                                                uppercase: true
                                            }

                                            Rajdhani {
                                                text: netCounting.inData.unit
                                                size: Texts.sm
                                                Layout.alignment: Qt.AlignRight
                                                color: Colors.redx30
                                                fontWeight: "medium"
                                                uppercase: true
                                            }

                                            Rajdhani {
                                                text: "in"
                                                size: Texts.sm
                                                color: Colors.redx30
                                                fontWeight: "medium"
                                                uppercase: true
                                            }

                                        }

                                    }

                                }

                            }

                            Rectangle {
                                height: 110
                                width: 217
                                color: "transparent"
                                Layout.alignment: Qt.AlignVCenter

                                NetTrafficBg {
                                }

                                RowLayout {
                                    spacing: 0
                                    width: 217

                                    FillX {
                                    }

                                    Rectangle {
                                        id: netGraphx

                                        property var maxDown: Traffic.formatSpeed(Traffic.maxRx > 0 ? Traffic.maxRx : Traffic.rxRate)
                                        property var down: Traffic.formatSpeed(Traffic.rxRate)
                                        property var up: Traffic.formatSpeed(Traffic.txRate)
                                        property var maxUp: Traffic.formatSpeed(Traffic.maxTx > 0 ? Traffic.maxTx : Traffic.txRate)

                                        width: 15

                                        ColumnLayout {
                                            height: 110
                                            width: 15

                                            Rajdhani {
                                                text: netGraphx.maxUp.value
                                                size: Texts.xxxs
                                                color: Colors.redx
                                                fontWeight: "medium"
                                                uppercase: true
                                            }

                                            FillY {
                                            }

                                            Rajdhani {
                                                text: netGraphx.up.value
                                                size: Texts.xxxs
                                                color: Colors.redx
                                                fontWeight: "medium"
                                                uppercase: true
                                            }

                                            Rajdhani {
                                                text: netGraphx.down.value
                                                size: Texts.xxxs
                                                color: Colors.redx
                                                fontWeight: "medium"
                                                uppercase: true
                                            }

                                            FillY {
                                            }

                                            Rajdhani {
                                                text: netGraphx.maxDown.value
                                                size: Texts.xxxs
                                                color: Colors.redx
                                                fontWeight: "medium"
                                                uppercase: true
                                            }

                                        }

                                    }

                                }

                                NetDownEcg {
                                    id: netGraph

                                    anchors.fill: parent
                                    anchors.margins: 2
                                    upRate: Math.min(1, Traffic.txRate / (100 * 1024))
                                    downRate: Math.min(1, Traffic.rxRate / (500 * 1024))
                                    noiseAmount: 4.5
                                    snapChance: 0.35
                                    snapStrength: 0.55
                                }

                            }

                        }

                    }

                    Rectangle {
                        width: 4
                        height: 470
                        color: "transparent"
                    }

                }

                layer.effect: DropShadow {
                    samples: 17
                    source: contentWrap
                    horizontalOffset: 0
                    verticalOffset: 0
                    radius: 5
                    color: Colors.redx10
                }

            }

            Rectangle {
                width: 20
                height: root.panelHeight
                color: "transparent"

                Rectangle {
                    z: 2
                    width: 2
                    height: 270
                    color: Colors.blackx
                    anchors.verticalCenter: parent.verticalCenter
                }

                NetRightBracket {
                    z: 1
                    boxWidth: 20
                    boxHeight: root.panelHeight
                    bgColor: Colors.redx80
                    borderColor: "transparent"
                    borderWidth: 0
                }

            }

        }

    }

}
