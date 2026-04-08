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

    property bool anyPanelActive: QuickhackState.quickhackActive
    //property bool anyPanelActive: QuickhackState.toggleQuickhack
    required property var screen
    property real hackWrap: 0
    property real thugWrap: 0
    property real shakeOffset: 0
    property int selectedIndex: 0
    property int hoveredIndex: -1
    property int keyboardHoverIndex: -1

    signal requestClose()

    function currentInfo() {
        if (!quickHackList || !quickHackList.model)
            return null;

        if (hoveredIndex !== -1)
            return quickHackList.model[hoveredIndex];

        return quickHackList.model[selectedIndex];
    }

    function launchRoot() {
        if (!quickHackList || quickHackList.count === 0)
            return ;

        const i = quickHackList.currentIndex;
        if (i < 0 || i >= quickHackList.count)
            return ;

        const item = quickHackList.model.get ? quickHackList.model.get(i) : quickHackList.model[i];
        if (item && item.execute) {
            item.execute();
            requestClose();
        }
    }

    onRequestClose: {
        QuickhackState.closeQuickhack();
    }
    visible: anyPanelActive
    WlrLayershell.keyboardFocus: anyPanelActive
    screen: screen
    color: Colors.blackx70
    //WlrLayershell.layer: WlrLayer.Bottom
    WlrLayershell.layer: WlrLayer.Overlay
    implicitWidth: 1366
    implicitHeight: 768
    onAnyPanelActiveChanged: {
        if (anyPanelActive) {
            hackIn.play();
            contentOpenAnim.start();
        } else {
            hackOut.play();
            contentCloseAnim.start();
        }
    }

    QuickHackList {
        id: model
    }

    Ram {
        id: ram
    }

    Swap {
        id: swap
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
        id: hoverSound

        source: "../assets/fx/hover.wav"
    }

    SoundEffect {
        id: hackOut

        source: "../assets/fx/notify-out.wav"
        volume: 0.8
    }

    SoundEffect {
        id: hackIn

        source: "../assets/fx/notify-in.wav"
        volume: 0.8
    }

    IpcHandler {
        function toggle() {
            QuickhackState.toggleQuickhack();
        }

        target: "quickhack"
    }

    SequentialAnimation {
        id: contentOpenAnim

        onStopped: {
            shakeAnim.start();
        }

        PropertyAnimation {
            target: hackWrapY
            property: "height"
            to: 550
            duration: 250
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: ramWrapX
            property: "width"
            to: 670
            duration: 250
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: thugWrapY
            property: "height"
            to: 550
            duration: 250
            easing.type: Easing.OutCubic
        }

    }

    SequentialAnimation {
        id: contentCloseAnim

        PropertyAnimation {
            target: ramWrapX
            property: "width"
            to: 0
            duration: 250
            easing.type: Easing.OutCubic
        }

    }

    anchors {
        left: true
        top: true
        right: true
        bottom: true
    }

    FocusScope {
        focus: true
        Keys.onPressed: (event) => {
            if (!QuickhackState.quickhackActive)
                return ;

            if (event.key === Qt.Key_Escape) {
                contentOpenAnim.start();
                QuickhackState.closeQuickhack();
                event.accepted = true;
            }
            switch (event.key) {
            case Qt.Key_Up:
                if (quickHackList.currentIndex > 0) {
                    quickHackList.currentIndex--;
                    root.selectedIndex = quickHackList.currentIndex;
                    root.keyboardHoverIndex = quickHackList.currentIndex;
                    quickHackList.positionViewAtIndex(quickHackList.currentIndex, ListView.Contain);
                }
                hoverSound.play();
                event.accepted = true;
                break;
            case Qt.Key_Down:
                if (quickHackList.currentIndex < quickHackList.count - 1) {
                    quickHackList.currentIndex++;
                    root.selectedIndex = quickHackList.currentIndex;
                    root.keyboardHoverIndex = quickHackList.currentIndex;
                    quickHackList.positionViewAtIndex(quickHackList.currentIndex, ListView.Contain);
                }
                hoverSound.play();
                event.accepted = true;
                break;
            case Qt.Key_Return:
            case Qt.Key_Enter:
                {
                    launchRoot();
                    event.accepted = true;
                    break;
                };
            }
        }
        anchors.fill: parent

        Rectangle {
            height: 650
            width: 1250
            anchors.centerIn: parent
            color: "transparent"
            Layout.alignment: Qt.AlignTop

            ColumnLayout {
                id: mainRow

                anchors.topMargin: 0
                anchors.leftMargin: 0 + root.shakeOffset
                spacing: 0
                anchors.fill: parent

                Rectangle {
                    width: 1250
                    height: 10
                    Layout.alignment: Qt.AlignTop
                    color: "transparent"
                }

                Rectangle {
                    width: 1250
                    Layout.alignment: Qt.AlignTop
                    height: 590
                    color: "transparent"

                    RowLayout {
                        anchors.fill: parent
                        spacing: 0
                        Layout.fillWidth: true

                        Rectangle {
                            id: hackWrapY

                            width: 300
                            Layout.alignment: Qt.AlignTop
                            height: 0
                            color: "transparent"
                            clip: true

                            Rectangle {
                                id: contenthack

                                width: 300
                                height: parent.height
                                color: "transparent"

                                RowLayout {
                                    anchors.fill: parent
                                    spacing: 5

                                    Rectangle {
                                        Layout.preferredWidth: 20
                                        Layout.alignment: Qt.AlignTop
                                        color: "transparent"

                                        ColumnLayout {
                                            spacing: 80
                                            anchors.fill: parent
                                            anchors.topMargin: 50

                                            Rectangle {
                                                Layout.alignment: Qt.AlignTop
                                                width: 24
                                                height: 25
                                                color: "transparent"

                                                BinLinesState {
                                                    animate: anyPanelActive
                                                }

                                            }

                                        }

                                    }

                                    ColumnLayout {
                                        id: quickHackRoot

                                        anchors.topMargin: 100
                                        spacing: 0

                                        Orbitron {
                                            size: 5
                                            text: "RESOURCES V.2304.300"
                                        }

                                        Rajdhani {
                                            id: avail

                                            text: "AVALIABLE QUICKHACks:"
                                            color: Colors.redx
                                            fontWeight: "semibold"
                                            size: 16
                                            uppercase: true
                                            layer.enabled: true
                                            layer.smooth: true

                                            layer.effect: DropShadow {
                                                samples: 17
                                                source: avail
                                                horizontalOffset: 0
                                                verticalOffset: 0
                                                radius: 7
                                                color: Colors.redx
                                            }

                                        }

                                        BorderXRed40 {
                                            lineWidth: 260
                                        }

                                        Rajdhani {
                                            text: "blackarch"
                                            color: Colors.redx40
                                            fontWeight: "semibold"
                                            size: 8
                                            uppercase: true
                                        }

                                        Rectangle {
                                            height: 10
                                        }

                                        Rectangle {
                                            width: 300
                                            height: 400
                                            color: "transparent"

                                            ColumnLayout {
                                                anchors.margins: 5
                                                spacing: 1
                                                anchors.fill: parent

                                                ListView {
                                                    id: quickHackList

                                                    Component.onCompleted: {
                                                        quickHackList.currentIndex = 1;
                                                        root.selectedIndex = 1;
                                                    }
                                                    onCurrentIndexChanged: {
                                                        root.selectedIndex = currentIndex;
                                                    }
                                                    width: 265
                                                    height: 390
                                                    spacing: 3
                                                    model: model.values

                                                    delegate: Rectangle {
                                                        id: delegateRoot

                                                        property bool keyboardHovered: root.keyboardHoverIndex === index
                                                        property bool hovered: false

                                                        onKeyboardHoveredChanged: {
                                                            if (keyboardHovered) {
                                                                hoverOnceAnim.stop();
                                                                hoverImg.x = -30;
                                                                hoverImg.opacity = 0;
                                                                hoverOnceAnim.start();
                                                            }
                                                        }
                                                        width: 263
                                                        height: 45
                                                        color: "transparent"
                                                        states: [
                                                            State {
                                                                name: "idle"
                                                                when: (delegateRoot.hovered || delegateRoot.keyboardHovered) && !ListView.isCurrentItem
                                                            },
                                                            State {
                                                                name: "hover"
                                                                when: (delegateRoot.hovered || delegateRoot.keyboardHovered) && !ListView.isCurrentItem

                                                                PropertyChanges {
                                                                    target: hoverImg
                                                                    x: 90
                                                                    opacity: 0.3
                                                                }

                                                            },
                                                            State {
                                                                name: "active"
                                                                when: ListView.isCurrentItem
                                                            }
                                                        ]
                                                        transitions: [
                                                            Transition {
                                                                from: "idle"
                                                                to: "hover"

                                                                ParallelAnimation {
                                                                    NumberAnimation {
                                                                        target: hoverImg
                                                                        property: "x"
                                                                        duration: 250
                                                                        easing.type: Easing.OutCubic
                                                                    }

                                                                    NumberAnimation {
                                                                        target: hoverImg
                                                                        property: "opacity"
                                                                        duration: 250
                                                                    }

                                                                }

                                                            },
                                                            Transition {
                                                                from: "hover"
                                                                to: "idle"

                                                                ParallelAnimation {
                                                                    NumberAnimation {
                                                                        target: hoverImg
                                                                        property: "x"
                                                                        duration: 250
                                                                        easing.type: Easing.InCubic
                                                                    }

                                                                    NumberAnimation {
                                                                        target: hoverImg
                                                                        property: "opacity"
                                                                        duration: 250
                                                                    }

                                                                }

                                                            }
                                                        ]

                                                        SequentialAnimation {
                                                            id: hoverOnceAnim

                                                            running: false

                                                            ParallelAnimation {
                                                                NumberAnimation {
                                                                    target: hoverImg
                                                                    property: "x"
                                                                    from: -30
                                                                    to: 100
                                                                    duration: 250
                                                                    easing.type: Easing.OutCubic
                                                                }

                                                                SequentialAnimation {
                                                                    NumberAnimation {
                                                                        target: hoverImg
                                                                        property: "opacity"
                                                                        from: 0
                                                                        to: 0.7
                                                                        duration: 250
                                                                    }

                                                                    NumberAnimation {
                                                                        target: hoverImg
                                                                        property: "opacity"
                                                                        from: 0.8
                                                                        to: 0
                                                                        duration: 250
                                                                    }

                                                                }

                                                            }

                                                        }

                                                        MouseArea {
                                                            anchors.fill: parent
                                                            hoverEnabled: true
                                                            cursorShape: Qt.PointingHandCursor
                                                            onEntered: {
                                                                delegateRoot.hovered = true;
                                                                root.keyboardHoverIndex = -1;
                                                                hoverOnceAnim.stop();
                                                                hoverSound.play();
                                                                hoverImg.x = -30;
                                                                root.hoveredIndex = index;
                                                                hoverImg.opacity = 0;
                                                                hoverOnceAnim.start();
                                                            }
                                                            onExited: {
                                                                delegateRoot.hovered = false;
                                                                root.hoveredIndex = -1;
                                                                hoverOnceAnim.stop();
                                                                hoverImg.x = -30;
                                                                hoverImg.opacity = 0;
                                                            }
                                                            onClicked: {
                                                                //ListView.view.currentIndex = index;
                                                                //root.selectedIndex = index;
                                                                root.launchRoot();
                                                            }
                                                        }

                                                        HackButtonCell {
                                                            shadowColor: delegateRoot.state === "active" ? Colors.greyx40 : (delegateRoot.hovered || delegateRoot.keyboardHovered) ? Colors.greyx40 : Colors.greyx30
                                                            shadowRadius: delegateRoot.state === "active" ? 10 : (delegateRoot.hovered || delegateRoot.keyboardHovered) ? 10 : 4
                                                            boxWidth: parent.width
                                                            boxHeight: parent.height
                                                            bgColor: delegateRoot.state === "active" ? Colors.greyx10 : (delegateRoot.hovered || delegateRoot.keyboardHovered) ? Colors.greyx10 : Colors.blackx40
                                                            borderColor: delegateRoot.state === "active" ? Colors.greyx40 : (delegateRoot.hovered || delegateRoot.keyboardHovered) ? Colors.greyx40 : Colors.greyx30
                                                            borderWidth: delegateRoot.state === "active" ? 2 : (delegateRoot.hovered || delegateRoot.keyboardHovered) ? 2 : 1
                                                        }

                                                        Rectangle {
                                                            id: hoverImg

                                                            width: 130
                                                            height: 45
                                                            y: -2
                                                            x: -30
                                                            opacity: 0
                                                            layer.enabled: true
                                                            layer.smooth: true
                                                            color: "transparent"

                                                            Canvas {
                                                                id: trapezoidCanvas

                                                                anchors.fill: parent
                                                                onPaint: {
                                                                    var ctx = getContext("2d");
                                                                    ctx.reset();
                                                                    ctx.clearRect(0, 0, width, height);
                                                                    var gradient = ctx.createLinearGradient(0, 0, width, height);
                                                                    gradient.addColorStop(0, "transparent");
                                                                    gradient.addColorStop(0.2, "transparent");
                                                                    gradient.addColorStop(0.5, Colors.greyx10);
                                                                    gradient.addColorStop(1, Colors.greyx80);
                                                                    ctx.fillStyle = gradient;
                                                                    ctx.beginPath();
                                                                    ctx.moveTo(width * 0.25, 0);
                                                                    ctx.lineTo(width, 0);
                                                                    ctx.lineTo(width * 0.75, height);
                                                                    ctx.lineTo(0, height);
                                                                    ctx.closePath();
                                                                    ctx.fill();
                                                                }
                                                            }

                                                            layer.effect: DropShadow {
                                                                samples: 17
                                                                source: hoverImg
                                                                horizontalOffset: 0
                                                                verticalOffset: 0
                                                                radius: 10
                                                                color: Colors.greyx
                                                            }

                                                        }

                                                        RowLayout {
                                                            anchors.fill: parent
                                                            spacing: 8

                                                            Item {
                                                                width: 5
                                                            }

                                                            Rectangle {
                                                                Layout.fillWidth: true
                                                                height: 40
                                                                color: "transparent"

                                                                ColumnLayout {
                                                                    spacing: 1

                                                                    Rectangle {
                                                                        width: 180
                                                                        height: 17
                                                                        color: "transparent"
                                                                        Layout.alignment: Qt.AlignTop | Qt.AlignLeft

                                                                        Text {
                                                                            id: modelName

                                                                            topPadding: 2
                                                                            text: modelData.name
                                                                            color: Colors.greyx
                                                                            font.capitalization: Font.AllUppercase
                                                                            Layout.fillWidth: true
                                                                            font.weight: Font.DemiBold
                                                                            font.pixelSize: 14
                                                                            font.family: "Rajdhani"
                                                                        }

                                                                    }

                                                                    Rectangle {
                                                                        width: 30
                                                                        height: 14
                                                                        color: "transparent"
                                                                        border.color: Colors.cyanx
                                                                        border.width: 1
                                                                        radius: 2

                                                                        Text {
                                                                            id: modelStatus

                                                                            anchors.centerIn: parent
                                                                            topPadding: 1
                                                                            color: Colors.greyx
                                                                            font.capitalization: Font.AllUppercase
                                                                            font.bold: true
                                                                            font.pixelSize: 8
                                                                            font.family: "Rajdhani"
                                                                            text: delegateRoot.state === "active" ? "ACTIVE" : delegateRoot.state === "hover" ? "SELECT" : "READY"
                                                                        }

                                                                    }

                                                                }

                                                            }

                                                            Rectangle {
                                                                width: 32
                                                                height: 38
                                                                color: "transparent"

                                                                Rectangle {
                                                                    width: 32
                                                                    height: 38
                                                                    anchors.right: parent.right
                                                                    anchors.rightMargin: 3
                                                                    color: "transparent"

                                                                    HackIconCell {
                                                                        boxWidth: 32
                                                                        boxHeight: parent.height
                                                                        bgColor: delegateRoot.state === "active" ? Colors.greyx10 : (delegateRoot.hovered || delegateRoot.keyboardHovered) ? Colors.greyx10 : Colors.greyx10
                                                                        borderColor: delegateRoot.state === "active" ? Colors.greyx70 : (delegateRoot.hovered || delegateRoot.keyboardHovered) ? Colors.greyx70 : Colors.greyx30
                                                                        borderWidth: delegateRoot.state === "active" ? 1 : (delegateRoot.hovered || delegateRoot.keyboardHovered) ? 1 : 1
                                                                    }

                                                                    Image {
                                                                        id: hackIcon

                                                                        width: 16
                                                                        height: 16
                                                                        anchors.centerIn: parent
                                                                        source: "../assets/icons/hack/hack-icon.png"
                                                                        fillMode: Image.PreserveAspectFit

                                                                        transform: Rotation {
                                                                            origin.x: hackIcon.width / 2
                                                                            origin.y: hackIcon.height / 2
                                                                            angle: {
                                                                                if (delegateRoot.state === "active")
                                                                                    return 90;

                                                                                if (delegateRoot.hovered || delegateRoot.keyboardHovered)
                                                                                    return 90;

                                                                                return 0;
                                                                            }

                                                                            Behavior on angle {
                                                                                NumberAnimation {
                                                                                    duration: 500
                                                                                    easing.type: Easing.InOutQuad
                                                                                }

                                                                            }

                                                                        }

                                                                    }

                                                                }

                                                            }

                                                        }

                                                    }

                                                }

                                                BorderXRed40 {
                                                    lineWidth: quickHackList.implicitWidth
                                                }

                                                RowLayout {
                                                    spacing: 15

                                                    SysImgText {
                                                        pt: 7
                                                        size: 5
                                                    }

                                                    Rectangle {
                                                        width: qhackStop.implicitWidth
                                                        height: qhackStop.implicitHeight
                                                        color: "transparent"

                                                        PanelActionOutLabel {
                                                            id: qhackStop

                                                            keyText: "󰌑"
                                                            labelText: "LAUNCH"
                                                        }

                                                    }

                                                    Rectangle {
                                                        width: qhackExit.implicitWidth
                                                        height: qhackExit.implicitHeight
                                                        color: "transparent"

                                                        PanelActionOutLabel {
                                                            id: qhackExit

                                                            keyText: "esc"
                                                            labelText: "CLose"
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
                            width: 670
                            height: 590
                            color: "transparent"

                            ColumnLayout {
                                spacing: 0

                                Rectangle {
                                    id: ramWrapX

                                    width: 0
                                    Layout.alignment: Qt.AlignCenter
                                    height: 80
                                    color: "transparent"
                                    clip: true

                                    Rectangle {
                                        id: contentram

                                        width: parent.width
                                        height: parent.height
                                        color: "transparent"

                                        RowLayout {
                                            anchors.centerIn: parent
                                            spacing: 5

                                            BinLinesState {
                                                Layout.alignment: Qt.AlignTop
                                                animate: anyPanelActive
                                            }

                                            Rectangle {
                                                width: 320
                                                color: "transparent"
                                                height: 80

                                                ColumnLayout {
                                                    id: quickHackRamBox

                                                    Layout.fillWidth: true
                                                    spacing: 0

                                                    Orbitron {
                                                        size: 5
                                                        color: Colors.redx80
                                                        text: "RESOURCES V.1.001.1"
                                                    }

                                                    Rectangle {
                                                        width: quickHackRamBox.width
                                                        height: 85
                                                        Layout.fillWidth: true
                                                        color: "transparent"

                                                        ColumnLayout {
                                                            spacing: 3

                                                            Rectangle {
                                                                Layout.fillWidth: true
                                                                height: 16
                                                                color: "transparent"

                                                                RowLayout {
                                                                    anchors.fill: parent
                                                                    spacing: 90

                                                                    Rajdhani {
                                                                        id: ramTitle

                                                                        text: "CYBERDECK RAM:"
                                                                        uppercase: true
                                                                        fontWeight: "semibold"
                                                                        color: Colors.redx
                                                                        size: 16
                                                                        layer.enabled: true
                                                                        layer.smooth: true

                                                                        layer.effect: DropShadow {
                                                                            samples: 17
                                                                            source: ramTitle
                                                                            horizontalOffset: 0
                                                                            verticalOffset: 0
                                                                            radius: 10
                                                                            color: Colors.redx
                                                                        }

                                                                    }

                                                                    RowLayout {
                                                                        spacing: 0

                                                                        Rajdhani {
                                                                            id: ramUses

                                                                            text: ram.ramUse
                                                                            uppercase: true
                                                                            color: Colors.greyx
                                                                            size: 16
                                                                            layer.enabled: true
                                                                            layer.smooth: true

                                                                            layer.effect: DropShadow {
                                                                                samples: 17
                                                                                source: ramUses
                                                                                horizontalOffset: 0
                                                                                verticalOffset: 0
                                                                                radius: 10
                                                                                color: Colors.greyx
                                                                            }

                                                                        }

                                                                        Rajdhani {
                                                                            id: ramTot

                                                                            text: "(" + ram.totalRam + ")"
                                                                            color: Colors.redx
                                                                            uppercase: true
                                                                            fontWeight: "bold"
                                                                            size: 16
                                                                            layer.enabled: true
                                                                            layer.smooth: true

                                                                            layer.effect: DropShadow {
                                                                                samples: 17
                                                                                source: ramTot
                                                                                horizontalOffset: 0
                                                                                verticalOffset: 0
                                                                                radius: 10
                                                                                color: Colors.redx
                                                                            }

                                                                        }

                                                                    }

                                                                }

                                                            }

                                                            BorderXRed40 {
                                                                lineWidth: 300
                                                            }

                                                            Rajdhani {
                                                                uppercase: true
                                                                fontWeight: "semibold"
                                                                text: "blackarch"
                                                                color: Colors.redx40
                                                                Layout.fillWidth: true
                                                                size: 8
                                                            }

                                                            Rectangle {
                                                                id: ramBarx

                                                                width: 150
                                                                height: 35
                                                                color: "transparent"

                                                                Rectangle {
                                                                    id: ramBarUsingPng

                                                                    width: ramBarx.width
                                                                    height: ramBarx.height
                                                                    color: "transparent"
                                                                    z: 2

                                                                    RowLayout {
                                                                        spacing: 3

                                                                        Repeater {
                                                                            model: 20

                                                                            Rectangle {
                                                                                id: ramBars

                                                                                width: 11
                                                                                height: ramBarx.height
                                                                                color: "transparent"
                                                                                layer.enabled: true
                                                                                layer.smooth: true

                                                                                RamBar {
                                                                                    barWidth: parent.width
                                                                                    height: ramBarx.height
                                                                                    barColor: index < ram.ramSlotsUsed ? Colors.redx : Colors.redx30
                                                                                }

                                                                                Text {
                                                                                    text: ""
                                                                                    font.pixelSize: 4
                                                                                    color: Colors.blackx
                                                                                    leftPadding: 2
                                                                                    topPadding: 2
                                                                                }

                                                                                layer.effect: DropShadow {
                                                                                    samples: 17
                                                                                    source: ramBars
                                                                                    horizontalOffset: 0
                                                                                    verticalOffset: 0
                                                                                    radius: 7
                                                                                    color: Colors.redx
                                                                                }

                                                                            }

                                                                        }

                                                                    }

                                                                }

                                                                Rectangle {
                                                                    id: swapBarUsingPng

                                                                    width: ramBarx.width
                                                                    height: ramBarx.height
                                                                    color: "transparent"
                                                                    z: 3

                                                                    RowLayout {
                                                                        spacing: 2

                                                                        Repeater {
                                                                            model: 20

                                                                            Rectangle {
                                                                                visible: index < swap.swapSlotsUsed
                                                                                width: 11
                                                                                height: ramBarx.height
                                                                                color: "transparent"

                                                                                RamBar {
                                                                                    barWidth: parent.width
                                                                                    barHeight: parent.height
                                                                                    barColor: Colors.greyx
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

                                        }

                                    }

                                }

                            }

                        }

                        Rectangle {
                            id: thugWrapY

                            Layout.alignment: Qt.AlignTop
                            width: 280
                            height: 0
                            color: "transparent"
                            clip: true

                            Rectangle {
                                id: contentthug

                                width: parent.width
                                height: parent.height
                                color: "transparent"

                                ColumnLayout {
                                    id: contentColumn

                                    anchors.fill: parent
                                    spacing: 10

                                    Rectangle {
                                        color: "transparent"
                                        width: 280 + 5
                                        implicitHeight: quickHackInfo.implicitHeight

                                        RowLayout {
                                            spacing: 15
                                            Layout.fillWidth: true
                                            Layout.alignment: Qt.AlignTop

                                            Rectangle {
                                                width: 255
                                                color: "transparent"

                                                ColumnLayout {
                                                    id: quickHackInfo

                                                    Layout.fillWidth: true
                                                    Layout.leftMargin: 4
                                                    Layout.topMargin: 0
                                                    spacing: 6

                                                    Orbitron {
                                                        text: "HACK INFO"
                                                        size: 5
                                                        Layout.alignment: Qt.AlignRight
                                                    }

                                                    ColumnLayout {
                                                        id: header

                                                        spacing: 2

                                                        Rajdhani {
                                                            id: thugs

                                                            text: "thug:"
                                                            color: Colors.redx
                                                            fontWeight: "semibold"
                                                            size: 16
                                                            uppercase: true
                                                            layer.enabled: true
                                                            layer.smooth: true

                                                            layer.effect: DropShadow {
                                                                samples: 17
                                                                source: thugs
                                                                horizontalOffset: 0
                                                                verticalOffset: 0
                                                                radius: 7
                                                                color: Colors.redx
                                                            }

                                                        }

                                                        BorderXRed40 {
                                                            lineWidth: 250
                                                        }

                                                        Rajdhani {
                                                            text: "blackarch"
                                                            color: Colors.redx40
                                                            fontWeight: "semibold"
                                                            size: 8
                                                            uppercase: true
                                                        }

                                                    }

                                                    Rectangle {
                                                        id: targetScan

                                                        implicitWidth: 265
                                                        implicitHeight: targetScanContent.implicitHeight + 10
                                                        color: Colors.blackx10

                                                        ColumnLayout {
                                                            id: targetScanContent

                                                            z: 1
                                                            spacing: 6
                                                            Layout.fillWidth: true

                                                            Text {
                                                                text: "TARGET SCAN"
                                                                leftPadding: 3
                                                                font.family: "Rajdhani"
                                                                font.pixelSize: 16
                                                                font.capitalization: Font.AllUppercase
                                                                font.bold: true
                                                                color: Colors.greyx
                                                            }

                                                            BorderXRed40 {
                                                                lineWidth: targetScanContent.width
                                                            }

                                                            Text {
                                                                leftPadding: 3
                                                                text: "ABOUT"
                                                                font.family: "Orbitron"
                                                                font.pixelSize: 8
                                                                font.capitalization: Font.AllUppercase
                                                                font.bold: true
                                                                color: Colors.redx40
                                                            }

                                                            BorderXRed40 {
                                                                lineWidth: targetScanContent.width
                                                            }

                                                            Text {
                                                                Layout.preferredWidth: 255
                                                                Layout.fillWidth: false
                                                                wrapMode: Text.Wrap
                                                                leftPadding: 3
                                                                text: root.currentInfo() ? root.currentInfo().comment : "N/A"
                                                                font.family: "Rajdhani"
                                                                font.capitalization: Font.AllUppercase
                                                                font.pixelSize: 12
                                                                font.weight: Font.DemiBold
                                                                color: Colors.greyx
                                                            }

                                                            Text {
                                                                text: "TYPE"
                                                                leftPadding: 3
                                                                font.family: "Orbitron"
                                                                font.pixelSize: 8
                                                                font.capitalization: Font.AllUppercase
                                                                font.bold: true
                                                                color: Colors.redx40
                                                            }

                                                            BorderXRed40 {
                                                                lineWidth: targetScanContent.width
                                                            }

                                                            Text {
                                                                Layout.preferredWidth: 255
                                                                leftPadding: 3
                                                                Layout.fillWidth: false
                                                                wrapMode: Text.Wrap
                                                                text: (root.currentInfo() && root.currentInfo().categories) ? root.currentInfo().categories : "N/A"
                                                                font.family: "Rajdhani"
                                                                font.capitalization: Font.AllUppercase
                                                                font.pixelSize: 14
                                                                font.weight: Font.DemiBold
                                                                color: Colors.greyx
                                                            }

                                                            Text {
                                                                leftPadding: 3
                                                                text: "CATEGORIES"
                                                                font.family: "Orbitron"
                                                                font.capitalization: Font.AllUppercase
                                                                font.pixelSize: 8
                                                                font.bold: true
                                                                color: Colors.redx40
                                                            }

                                                            BorderXRed40 {
                                                                lineWidth: targetScanContent.width
                                                            }

                                                            Text {
                                                                Layout.preferredWidth: 255
                                                                Layout.fillWidth: false
                                                                leftPadding: 3
                                                                font.capitalization: Font.AllUppercase
                                                                wrapMode: Text.Wrap
                                                                text: (root.currentInfo() && root.currentInfo().categories) ? root.currentInfo().categories : "N/A"
                                                                font.family: "Rajdhani"
                                                                font.pixelSize: 14
                                                                font.weight: Font.DemiBold
                                                                color: Colors.greyx
                                                            }

                                                        }

                                                    }

                                                    BorderXRed40 {
                                                        lineWidth: targetScan.width
                                                    }

                                                    SysImgText {
                                                    }

                                                }

                                            }

                                            Rectangle {
                                                width: 24
                                                height: 10
                                                color: "transparent"

                                                BinLinesState {
                                                    animate: anyPanelActive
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

        }

    }

}
