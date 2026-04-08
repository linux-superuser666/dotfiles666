import Qt5Compat.GraphicalEffects
import QtMultimedia
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
import qs.components.actions
import qs.components.brackets
import qs.components.buttons
import qs.components.icons
import qs.components.styles
import qs.components.texts
import qs.services
import qs.states

PanelWindow {
    // Component.onCompleted: { //debug only, uncomment if done
    //     console.log(ScreenshotService);
    //  }

    id: screenShot

    property bool anyPanelActive: PixelHackState.pixelHackActive
    required property var screen
    property bool keyboardMode: false
    property int currentIndex: 0

    WlrLayershell.keyboardFocus: anyPanelActive
    visible: anyPanelActive
    screen: screen
    color: Colors.blackx70
    WlrLayershell.layer: WlrLayer.Top
    implicitWidth: 1366
    implicitHeight: 768
    onAnyPanelActiveChanged: {
        if (anyPanelActive) {
            currentIndex = 4;
            screenshotIn.play();
        } else {
            screenshotOut.play();
        }
    }

    SoundEffect {
        id: screenshotOut

        source: "../assets/fx/notify-out.wav"
        volume: 0.8
    }

    SoundEffect {
        id: screenshotIn

        source: "../assets/fx/notify-in.wav"
        volume: 0.8
    }

    SoundEffect {
        id: hoverSound

        source: "../assets/fx/hover.wav"
    }

    anchors {
        top: true
        right: true
        bottom: true
        left: true
    }

    IpcHandler {
        function toggle() {
            PixelHackState.togglePixelHack();
        }

        target: "pixelhack"
    }

    FocusScope {
        // centerBottom

        id: rootScope

        function triggerButton(index) {
            switch (index) {
            case 0:
                // leftTop
                PixelHackState.closePixelHack();
                Qt.callLater(() => {
                    ScreenshotService.capture("full", 5);
                });
                break;
            case 1:
                // rightTop
                PixelHackState.closePixelHack();
                Qt.callLater(() => {
                    ScreenshotService.capture("full", 10);
                });
                break;
            case 2:
                // leftBottom
                PixelHackState.closePixelHack();
                Qt.callLater(() => {
                    Screenrecorder.toggle("full", 5);
                });
                break;
            case 3:
                // rightBottom
                PixelHackState.closePixelHack();
                Qt.callLater(() => {
                    Screenrecorder.toggle("full", 10);
                });
                break;
            case 4:
                // centerTop
                PixelHackState.closePixelHack();
                Qt.callLater(() => {
                    ScreenshotService.capture("full", 0);
                });
                break;
            case 5:
                // centerCenter
                PixelHackState.closePixelHack();
                Qt.callLater(() => {
                    Screenrecorder.toggle("stop", 0);
                });
                break;
            case 6:
                // centerBottom
                PixelHackState.closePixelHack();
                Qt.callLater(() => {
                    Screenrecorder.toggle("full", 0);
                });
                break;
            }
        }

        anchors.fill: parent
        focus: true
        Keys.onPressed: (event) => {
            if (!anyPanelActive)
                return ;

            keyboardMode = true;
            switch (event.key) {
            case Qt.Key_Escape:
                PixelHackState.closePixelHack();
                event.accepted = true;
                return ;
            case Qt.Key_Right:
                currentIndex = (currentIndex + 1) % 7;
                hoverSound.play();
                break;
            case Qt.Key_Left:
                currentIndex = (currentIndex - 1 + 7) % 7;
                hoverSound.play();
                break;
            case Qt.Key_Return:
            case Qt.Key_Enter:
                triggerButton(currentIndex);
                event.accepted = true;
                return ;
            default:
                return ;
            }
            event.accepted = true;
        }

        RowLayout {
            anchors.centerIn: parent

            Rectangle {
                id: popUp

                width: 900
                height: 550
                color: "transparent"

                Rectangle {
                    //backgrounds
                    width: 900
                    height: 550
                    color: "transparent"

                    Image {
                        id: bgNormal

                        z: 1
                        width: parent.width
                        height: parent.height
                        Layout.alignment: Qt.AlignHCenter
                        source: "../assets/record/normal.png"
                        fillMode: Image.PreserveAspectFit
                    }

                    Image {
                        id: bgCenterCenter

                        z: 2
                        opacity: centerCenter.hover ? 1 : 0
                        width: parent.width
                        height: parent.height
                        Layout.alignment: Qt.AlignHCenter
                        source: "../assets/record/centerCenter.png"
                        fillMode: Image.PreserveAspectFit

                        Behavior on opacity {
                            NumberAnimation {
                                duration: 500
                                easing.type: Easing.InOutQuad
                            }

                        }

                    }

                    Image {
                        id: bgLeftTop

                        z: 2
                        opacity: leftTop.hover ? 1 : 0
                        width: parent.width
                        height: parent.height
                        Layout.alignment: Qt.AlignHCenter
                        source: "../assets/record/leftTop.png"
                        fillMode: Image.PreserveAspectFit

                        Behavior on opacity {
                            NumberAnimation {
                                duration: 500
                                easing.type: Easing.InOutQuad
                            }

                        }

                    }

                    Image {
                        id: bgCenterTop

                        z: 2
                        opacity: centerTop.hover ? 1 : 0
                        width: parent.width
                        height: parent.height
                        Layout.alignment: Qt.AlignHCenter
                        source: "../assets/record/centerTop.png"
                        fillMode: Image.PreserveAspectFit

                        Behavior on opacity {
                            NumberAnimation {
                                duration: 500
                                easing.type: Easing.InOutQuad
                            }

                        }

                    }

                    Image {
                        id: bgRightTop

                        z: 2
                        opacity: rightTop.hover ? 1 : 0
                        width: parent.width
                        height: parent.height
                        Layout.alignment: Qt.AlignHCenter
                        source: "../assets/record/rightTop.png"
                        fillMode: Image.PreserveAspectFit

                        Behavior on opacity {
                            NumberAnimation {
                                duration: 500
                                easing.type: Easing.InOutQuad
                            }

                        }

                    }

                    Image {
                        id: bgLeftBottom

                        z: 2
                        opacity: leftBottom.hover ? 1 : 0
                        width: parent.width
                        height: parent.height
                        Layout.alignment: Qt.AlignHCenter
                        source: "../assets/record/leftBottom.png"
                        fillMode: Image.PreserveAspectFit

                        Behavior on opacity {
                            NumberAnimation {
                                duration: 500
                                easing.type: Easing.InOutQuad
                            }

                        }

                    }

                    Image {
                        id: bgCenterBottom

                        z: 2
                        opacity: centerBottom.hover ? 1 : 0
                        width: parent.width
                        height: parent.height
                        Layout.alignment: Qt.AlignHCenter
                        source: "../assets/record/centerBottom.png"
                        fillMode: Image.PreserveAspectFit

                        Behavior on opacity {
                            NumberAnimation {
                                duration: 500
                                easing.type: Easing.InOutQuad
                            }

                        }

                    }

                    Image {
                        id: bgRightBottom

                        z: 2
                        opacity: rightBottom.hover ? 1 : 0
                        width: parent.width
                        height: parent.height
                        Layout.alignment: Qt.AlignHCenter
                        source: "../assets/record/rightBottom.png"
                        fillMode: Image.PreserveAspectFit

                        Behavior on opacity {
                            NumberAnimation {
                                duration: 500
                                easing.type: Easing.InOutQuad
                            }

                        }

                    }

                }

                RowLayout {
                    //sides button
                    z: 3
                    spacing: 0
                    anchors.centerIn: parent

                    Rectangle {
                        id: wrapButtons

                        width: 460
                        height: 550
                        color: "transparent"

                        Rectangle {
                            width: 460
                            height: 550
                            color: "transparent"

                            GridLayout {
                                anchors.centerIn: parent
                                width: parent.width
                                height: parent.height
                                columns: 3
                                rows: 3
                                columnSpacing: 0
                                rowSpacing: 0

                                Rectangle {
                                    id: leftTop

                                    property bool hover: keyboardMode ? currentIndex === 0 : leftT.containsMouse

                                    layer.enabled: true
                                    layer.smooth: true
                                    Layout.fillWidth: true
                                    Layout.fillHeight: true
                                    color: "transparent"

                                    Rectangle {
                                        anchors.bottom: parent.bottom
                                        anchors.bottomMargin: 5
                                        anchors.horizontalCenter: parent.horizontalCenter
                                        width: 172
                                        height: 111
                                        color: "transparent"

                                        ChevDownButton {
                                            z: 2
                                            shapeWidth: parent.width
                                            shapeHeight: parent.height
                                            strokeWidth: 2
                                            fillStart: leftTop.hover ? Colors.darkredx : Colors.darkredx
                                            fillEnd: leftTop.hover ? Colors.redx30 : Colors.darkredx
                                            strokeColor: leftTop.hover ? Colors.redx30 : Colors.redx30
                                        }

                                        ChevDownButton {
                                            z: 1
                                            shapeWidth: parent.width
                                            shapeHeight: parent.height
                                            strokeWidth: 2
                                            fillStart: Colors.darkbluex
                                            fillEnd: Colors.darkbluex
                                            strokeColor: Colors.darkbluex
                                        }

                                        ColumnLayout {
                                            z: 3
                                            spacing: 5
                                            anchors.horizontalCenter: parent.horizontalCenter
                                            anchors.verticalCenter: parent.verticalCenter

                                            Text {
                                                opacity: leftTop.hover ? 1 : 0.5
                                                text: "PixelSnap"
                                                font.pixelSize: 12
                                                font.family: "Rajdhani"
                                                color: Colors.greyx
                                                font.bold: true
                                                font.capitalization: Font.AllUppercase
                                                Layout.alignment: Qt.AlignHCenter
                                            }

                                            Image {
                                                opacity: leftTop.hover ? 1 : 0.5
                                                width: 20
                                                height: 20
                                                Layout.alignment: Qt.AlignHCenter
                                                source: "../assets/icons/screenC.png"
                                                fillMode: Image.PreserveAspectFit
                                            }

                                            Text {
                                                opacity: leftTop.hover ? 1 : 0.5
                                                text: "in 5S"
                                                font.pixelSize: 12
                                                font.family: "Rajdhani"
                                                color: Colors.greyx
                                                font.bold: true
                                                font.capitalization: Font.AllUppercase
                                                Layout.alignment: Qt.AlignHCenter
                                            }

                                        }

                                    }

                                    Rectangle {
                                        width: 55
                                        height: 8
                                        anchors.bottom: parent.bottom
                                        anchors.horizontalCenter: parent.horizontalCenter
                                        anchors.bottomMargin: 109
                                        color: "transparent"

                                        Text {
                                            opacity: 0.5
                                            text: "slurp nodes"
                                            font.pixelSize: 7
                                            font.family: "Rajdhani"
                                            color: Colors.redx
                                            anchors.horizontalCenter: parent.horizontalCenter
                                            font.capitalization: Font.AllUppercase
                                        }

                                    }

                                    Rectangle {
                                        width: 45
                                        height: 8
                                        color: "transparent"
                                        anchors.bottom: parent.bottom
                                        anchors.horizontalCenter: parent.horizontalCenter
                                        anchors.bottomMargin: leftTop.hover ? 2 : 5

                                        ChevDownBracket {
                                            shapeWidth: parent.width
                                            shapeHeight: parent.height
                                            strokeWidth: 1.2
                                            fillColor: leftTop.hover ? Colors.redx30 : Colors.darkredx
                                            strokeColor: leftTop.hover ? Colors.redx30 : Colors.redx30
                                        }

                                        Behavior on anchors.bottomMargin {
                                            NumberAnimation {
                                                duration: 500
                                                easing.type: Easing.InOutQuad
                                            }

                                        }

                                    }

                                    MouseArea {
                                        id: leftT

                                        anchors.fill: parent
                                        hoverEnabled: true
                                        cursorShape: Qt.PointingHandCursor
                                        onEntered: {
                                            keyboardMode = false;
                                            currentIndex = 0;
                                            hoverSound.play();
                                        }
                                        onClicked: rootScope.triggerButton(0)
                                    }

                                    layer.effect: DropShadow {
                                        source: leftTop
                                        horizontalOffset: 0
                                        verticalOffset: 0
                                        samples: leftTop.hover ? 10 : 5
                                        radius: leftTop.hover ? 10 : 5
                                        color: leftTop.hover ? Colors.redx30 : Colors.redx10
                                    }

                                }

                                Rectangle {
                                    width: 100
                                    Layout.fillHeight: true
                                    color: "transparent"
                                }

                                Rectangle {
                                    id: rightTop

                                    property bool hover: keyboardMode ? currentIndex === 1 : rightT.containsMouse

                                    layer.enabled: true
                                    layer.smooth: true
                                    Layout.fillWidth: true
                                    Layout.fillHeight: true
                                    color: "transparent"

                                    Rectangle {
                                        anchors.bottom: parent.bottom
                                        anchors.bottomMargin: 5
                                        anchors.horizontalCenter: parent.horizontalCenter
                                        width: 172
                                        height: 111
                                        color: "transparent"

                                        ChevDownButton {
                                            z: 2
                                            shapeWidth: parent.width
                                            strokeWidth: 2
                                            shapeHeight: parent.height
                                            fillStart: rightTop.hover ? Colors.darkredx : Colors.darkredx
                                            fillEnd: rightTop.hover ? Colors.redx30 : Colors.darkredx
                                            strokeColor: rightTop.hover ? Colors.redx30 : Colors.redx30
                                        }

                                        ChevDownButton {
                                            z: 1
                                            shapeWidth: parent.width
                                            shapeHeight: parent.height
                                            strokeWidth: 2
                                            fillStart: Colors.darkbluex
                                            fillEnd: Colors.darkbluex
                                            strokeColor: Colors.darkbluex
                                        }

                                        ColumnLayout {
                                            z: 3
                                            spacing: 5
                                            anchors.horizontalCenter: parent.horizontalCenter
                                            anchors.verticalCenter: parent.verticalCenter

                                            Text {
                                                opacity: rightTop.hover ? 1 : 0.5
                                                text: "PixelSnap"
                                                font.pixelSize: 12
                                                font.family: "Rajdhani"
                                                color: Colors.greyx
                                                font.bold: true
                                                font.capitalization: Font.AllUppercase
                                                Layout.alignment: Qt.AlignHCenter
                                            }

                                            Image {
                                                opacity: rightTop.hover ? 1 : 0.5
                                                width: 20
                                                height: 20
                                                Layout.alignment: Qt.AlignHCenter
                                                source: "../assets/icons/screenC.png"
                                                fillMode: Image.PreserveAspectFit
                                            }

                                            Text {
                                                opacity: rightTop.hover ? 1 : 0.5
                                                text: "in 10S"
                                                font.pixelSize: 12
                                                font.family: "Rajdhani"
                                                color: Colors.greyx
                                                font.bold: true
                                                font.capitalization: Font.AllUppercase
                                                Layout.alignment: Qt.AlignHCenter
                                            }

                                        }

                                    }

                                    Rectangle {
                                        width: 55
                                        height: 8
                                        anchors.bottom: parent.bottom
                                        anchors.horizontalCenter: parent.horizontalCenter
                                        anchors.bottomMargin: 109
                                        color: "transparent"

                                        Text {
                                            opacity: 0.5
                                            text: "slurp nodes"
                                            font.pixelSize: 7
                                            font.family: "Rajdhani"
                                            color: Colors.redx
                                            anchors.horizontalCenter: parent.horizontalCenter
                                            font.capitalization: Font.AllUppercase
                                        }

                                    }

                                    Rectangle {
                                        width: 45
                                        height: 8
                                        color: "transparent"
                                        anchors.bottom: parent.bottom
                                        anchors.horizontalCenter: parent.horizontalCenter
                                        anchors.bottomMargin: rightTop.hover ? 2 : 5

                                        ChevDownBracket {
                                            shapeWidth: parent.width
                                            shapeHeight: parent.height
                                            strokeWidth: 1.2
                                            fillColor: rightTop.hover ? Colors.redx30 : Colors.darkredx
                                            strokeColor: rightTop.hover ? Colors.redx30 : Colors.redx30
                                        }

                                        Behavior on anchors.bottomMargin {
                                            NumberAnimation {
                                                duration: 500
                                                easing.type: Easing.InOutQuad
                                            }

                                        }

                                    }

                                    MouseArea {
                                        id: rightT

                                        anchors.fill: parent
                                        hoverEnabled: true
                                        cursorShape: Qt.PointingHandCursor
                                        onEntered: {
                                            keyboardMode = false;
                                            currentIndex = 1;
                                            hoverSound.play();
                                        }
                                        onClicked: rootScope.triggerButton(1)
                                    }

                                    layer.effect: DropShadow {
                                        source: rightTop
                                        horizontalOffset: 0
                                        verticalOffset: 0
                                        samples: rightTop.hover ? 10 : 5
                                        radius: rightTop.hover ? 10 : 5
                                        color: rightTop.hover ? Colors.redx30 : Colors.redx10
                                    }

                                }

                                Rectangle {
                                    Layout.fillWidth: true
                                    height: 140
                                    color: "transparent"
                                }

                                Rectangle {
                                    width: 100
                                    height: 140
                                    color: "transparent"
                                }

                                Rectangle {
                                    Layout.fillWidth: true
                                    height: 140
                                    color: "transparent"
                                }

                                Rectangle {
                                    id: leftBottom

                                    property bool hover: keyboardMode ? currentIndex === 2 : leftB.containsMouse

                                    layer.enabled: true
                                    layer.smooth: true
                                    Layout.fillWidth: true
                                    Layout.fillHeight: true
                                    color: "transparent"

                                    MouseArea {
                                        id: leftB

                                        anchors.fill: parent
                                        hoverEnabled: true
                                        cursorShape: Qt.PointingHandCursor
                                        onEntered: {
                                            keyboardMode = false;
                                            currentIndex = 2;
                                            hoverSound.play();
                                        }
                                        onClicked: rootScope.triggerButton(2)
                                    }

                                    Rectangle {
                                        width: 55
                                        height: 8
                                        anchors.top: parent.top
                                        anchors.horizontalCenter: parent.horizontalCenter
                                        anchors.topMargin: 109
                                        color: "transparent"

                                        Text {
                                            opacity: 0.5
                                            text: "slurp nodes"
                                            font.pixelSize: 7
                                            font.family: "Rajdhani"
                                            color: Colors.redx
                                            anchors.horizontalCenter: parent.horizontalCenter
                                            font.capitalization: Font.AllUppercase
                                        }

                                    }

                                    Rectangle {
                                        width: 45
                                        height: 8
                                        color: "transparent"
                                        anchors.top: parent.top
                                        anchors.horizontalCenter: parent.horizontalCenter
                                        anchors.topMargin: leftBottom.hover ? 2 : 5

                                        ChevUpBracket {
                                            shapeWidth: parent.width
                                            shapeHeight: parent.height
                                            strokeWidth: 1.2
                                            fillColor: leftBottom.hover ? Colors.redx30 : Colors.darkredx
                                            strokeColor: leftBottom.hover ? Colors.redx30 : Colors.redx30
                                        }

                                        Behavior on anchors.topMargin {
                                            NumberAnimation {
                                                duration: 500
                                                easing.type: Easing.InOutQuad
                                            }

                                        }

                                    }

                                    Rectangle {
                                        width: 172
                                        height: 111
                                        color: "transparent"
                                        anchors.top: parent.top
                                        anchors.horizontalCenter: parent.horizontalCenter
                                        anchors.topMargin: 5

                                        ChevUpButton {
                                            z: 2
                                            shapeWidth: parent.width
                                            shapeHeight: parent.height
                                            strokeWidth: 2
                                            fillStart: leftBottom.hover ? Colors.redx30 : Colors.darkredx
                                            fillEnd: leftBottom.hover ? Colors.darkredx : Colors.darkredx
                                            strokeColor: leftBottom.hover ? Colors.redx30 : Colors.redx30
                                        }

                                        ChevUpButton {
                                            z: 1
                                            shapeWidth: parent.width
                                            shapeHeight: parent.height
                                            strokeWidth: 2
                                            fillStart: Colors.darkbluex
                                            fillEnd: Colors.darkbluex
                                            strokeColor: Colors.darkbluex
                                        }

                                        ColumnLayout {
                                            z: 3
                                            spacing: 5
                                            anchors.horizontalCenter: parent.horizontalCenter
                                            anchors.verticalCenter: parent.verticalCenter

                                            Text {
                                                opacity: leftBottom.hover ? 1 : 0.5
                                                text: "PixelRec"
                                                font.pixelSize: 12
                                                font.family: "Rajdhani"
                                                color: Colors.greyx
                                                font.bold: true
                                                font.capitalization: Font.AllUppercase
                                                Layout.alignment: Qt.AlignHCenter
                                            }

                                            Image {
                                                opacity: leftBottom.hover ? 1 : 0.5
                                                width: 20
                                                height: 20
                                                Layout.alignment: Qt.AlignHCenter
                                                source: "../assets/icons/screenC.png"
                                                fillMode: Image.PreserveAspectFit
                                            }

                                            Text {
                                                opacity: leftBottom.hover ? 1 : 0.5
                                                text: "in 5S"
                                                font.pixelSize: 12
                                                font.family: "Rajdhani"
                                                color: Colors.greyx
                                                font.bold: true
                                                font.capitalization: Font.AllUppercase
                                                Layout.alignment: Qt.AlignHCenter
                                            }

                                        }

                                    }

                                    layer.effect: DropShadow {
                                        source: leftBottom
                                        horizontalOffset: 0
                                        verticalOffset: 0
                                        samples: leftBottom.hover ? 10 : 5
                                        radius: leftBottom.hover ? 10 : 5
                                        color: leftBottom.hover ? Colors.redx30 : Colors.redx10
                                    }

                                }

                                Rectangle {
                                    width: 100
                                    Layout.fillHeight: true
                                    color: "transparent"
                                }

                                Rectangle {
                                    id: rightBottom

                                    property bool hover: keyboardMode ? currentIndex === 3 : rightB.containsMouse

                                    layer.enabled: true
                                    layer.smooth: true
                                    Layout.fillWidth: true
                                    Layout.fillHeight: true
                                    color: "transparent"

                                    MouseArea {
                                        id: rightB

                                        anchors.fill: parent
                                        hoverEnabled: true
                                        cursorShape: Qt.PointingHandCursor
                                        onEntered: {
                                            keyboardMode = false;
                                            currentIndex = 3;
                                            hoverSound.play();
                                        }
                                        onClicked: rootScope.triggerButton(3)
                                    }

                                    Rectangle {
                                        width: 45
                                        height: 8
                                        color: "transparent"
                                        anchors.top: parent.top
                                        anchors.horizontalCenter: parent.horizontalCenter
                                        anchors.topMargin: rightBottom.hover ? 2 : 5

                                        ChevUpBracket {
                                            shapeWidth: parent.width
                                            shapeHeight: parent.height
                                            strokeWidth: 1.2
                                            fillColor: rightBottom.hover ? Colors.redx30 : Colors.darkredx
                                            strokeColor: rightBottom.hover ? Colors.redx30 : Colors.redx30
                                        }

                                        Behavior on anchors.topMargin {
                                            NumberAnimation {
                                                duration: 500
                                                easing.type: Easing.InOutQuad
                                            }

                                        }

                                    }

                                    Rectangle {
                                        width: 172
                                        height: 111
                                        color: "transparent"
                                        anchors.top: parent.top
                                        anchors.horizontalCenter: parent.horizontalCenter
                                        anchors.topMargin: 5

                                        ChevUpButton {
                                            z: 2
                                            shapeWidth: parent.width
                                            shapeHeight: parent.height
                                            strokeWidth: 2
                                            fillStart: rightBottom.hover ? Colors.redx30 : Colors.darkredx
                                            fillEnd: rightBottom.hover ? Colors.darkredx : Colors.darkredx
                                            strokeColor: rightBottom.hover ? Colors.redx30 : Colors.redx30
                                        }

                                        ChevUpButton {
                                            z: 1
                                            shapeWidth: parent.width
                                            shapeHeight: parent.height
                                            strokeWidth: 2
                                            fillStart: Colors.darkbluex
                                            fillEnd: Colors.darkbluex
                                            strokeColor: Colors.darkbluex
                                        }

                                        ColumnLayout {
                                            z: 3
                                            spacing: 5
                                            anchors.horizontalCenter: parent.horizontalCenter
                                            anchors.verticalCenter: parent.verticalCenter

                                            Text {
                                                opacity: rightBottom.hover ? 1 : 0.5
                                                text: "PixelRec"
                                                font.pixelSize: 12
                                                font.family: "Rajdhani"
                                                color: Colors.greyx
                                                font.bold: true
                                                font.capitalization: Font.AllUppercase
                                                Layout.alignment: Qt.AlignHCenter
                                            }

                                            Image {
                                                width: 20
                                                height: 20
                                                Layout.alignment: Qt.AlignHCenter
                                                source: "../assets/icons/screenC.png"
                                            }

                                            Text {
                                                opacity: rightBottom.hover ? 1 : 0.5
                                                text: "in 10S"
                                                font.pixelSize: 12
                                                font.family: "Rajdhani"
                                                color: Colors.greyx
                                                font.bold: true
                                                font.capitalization: Font.AllUppercase
                                                Layout.alignment: Qt.AlignHCenter
                                            }

                                        }

                                    }

                                    Rectangle {
                                        width: 55
                                        height: 8
                                        anchors.top: parent.top
                                        anchors.horizontalCenter: parent.horizontalCenter
                                        anchors.topMargin: 109
                                        color: "transparent"

                                        Text {
                                            opacity: 0.5
                                            text: "slurp nodes"
                                            font.pixelSize: 7
                                            font.family: "Rajdhani"
                                            color: Colors.redx
                                            anchors.horizontalCenter: parent.horizontalCenter
                                            font.capitalization: Font.AllUppercase
                                        }

                                    }

                                    layer.effect: DropShadow {
                                        source: rightBottom
                                        horizontalOffset: 0
                                        verticalOffset: 0
                                        samples: rightBottom.hover ? 10 : 5
                                        radius: rightBottom.hover ? 10 : 5
                                        color: rightBottom.hover ? Colors.redx30 : Colors.redx10
                                    }

                                }

                            }

                        }

                    }

                }

                RowLayout {
                    z: 3
                    //center button
                    spacing: 0
                    anchors.centerIn: parent

                    Rectangle {
                        width: 192 // x 130
                        height: 550
                        color: "transparent"

                        GridLayout {
                            anchors.centerIn: parent
                            width: parent.width
                            height: parent.height
                            columns: 1
                            rows: 5
                            columnSpacing: 0
                            rowSpacing: 0

                            Rectangle {
                                id: centerTop

                                property bool hover: keyboardMode ? currentIndex === 4 : centerT.containsMouse

                                layer.enabled: true
                                layer.smooth: true
                                Layout.fillWidth: true
                                height: 130
                                color: "transparent"

                                MouseArea {
                                    id: centerT

                                    anchors.fill: parent
                                    hoverEnabled: true
                                    cursorShape: Qt.PointingHandCursor
                                    onEntered: {
                                        keyboardMode = false;
                                        currentIndex = 4;
                                        hoverSound.play();
                                    }
                                    onClicked: rootScope.triggerButton(4)
                                }

                                Rectangle {
                                    width: 45
                                    height: 8
                                    color: "transparent"
                                    anchors.top: parent.top
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    anchors.topMargin: centerTop.hover ? 2 : 5

                                    ChevUpBracket {
                                        shapeWidth: parent.width
                                        shapeHeight: parent.height
                                        strokeWidth: 1.2
                                        fillColor: centerTop.hover ? Colors.redx30 : Colors.darkredx
                                        strokeColor: centerTop.hover ? Colors.redx30 : Colors.redx30
                                    }

                                    Behavior on anchors.topMargin {
                                        NumberAnimation {
                                            duration: 500
                                            easing.type: Easing.InOutQuad
                                        }

                                    }

                                }

                                Rectangle {
                                    width: 55
                                    height: 8
                                    anchors.top: parent.top
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    anchors.topMargin: 109
                                    color: "transparent"

                                    Text {
                                        opacity: 0.5
                                        text: "slurp nodes"
                                        font.pixelSize: 7
                                        font.family: "Rajdhani"
                                        color: Colors.redx
                                        anchors.horizontalCenter: parent.horizontalCenter
                                        font.capitalization: Font.AllUppercase
                                    }

                                }

                                Rectangle {
                                    width: 172
                                    height: 111
                                    color: "transparent"
                                    anchors.top: parent.top
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    anchors.topMargin: 5

                                    ChevUpButton {
                                        z: 2
                                        shapeWidth: parent.width
                                        shapeHeight: parent.height
                                        strokeWidth: 2
                                        fillStart: centerTop.hover ? Colors.redx30 : Colors.darkredx
                                        fillEnd: centerTop.hover ? Colors.darkredx : Colors.darkredx
                                        strokeColor: centerTop.hover ? Colors.redx30 : Colors.redx30
                                    }

                                    ChevUpButton {
                                        z: 1
                                        shapeWidth: parent.width
                                        shapeHeight: parent.height
                                        strokeWidth: 2
                                        fillStart: Colors.darkbluex
                                        fillEnd: Colors.darkbluex
                                        strokeColor: Colors.darkbluex
                                    }

                                    ColumnLayout {
                                        z: 3
                                        spacing: 5
                                        anchors.horizontalCenter: parent.horizontalCenter
                                        anchors.verticalCenter: parent.verticalCenter

                                        Text {
                                            opacity: centerTop.hover ? 1 : 0.5
                                            text: "PixelSnap"
                                            font.pixelSize: 12
                                            font.family: "Rajdhani"
                                            color: Colors.greyx
                                            font.bold: true
                                            font.capitalization: Font.AllUppercase
                                            Layout.alignment: Qt.AlignHCenter
                                        }

                                        Image {
                                            opacity: centerTop.hover ? 1 : 0.5
                                            width: 20
                                            height: 20
                                            Layout.alignment: Qt.AlignHCenter
                                            source: "../assets/icons/screenC.png"
                                            fillMode: Image.PreserveAspectFit
                                        }

                                        Text {
                                            opacity: centerTop.hover ? 1 : 0.5
                                            text: "Screen"
                                            font.pixelSize: 12
                                            font.family: "Rajdhani"
                                            color: Colors.greyx
                                            font.bold: true
                                            font.capitalization: Font.AllUppercase
                                            Layout.alignment: Qt.AlignHCenter
                                        }

                                    }

                                }

                                layer.effect: DropShadow {
                                    source: centerTop
                                    horizontalOffset: 0
                                    verticalOffset: 0
                                    samples: centerTop.hover ? 10 : 5
                                    radius: centerTop.hover ? 10 : 5
                                    color: centerTop.hover ? Colors.redx30 : Colors.redx10
                                }

                            }

                            Rectangle {
                                Layout.fillWidth: true
                                height: 40
                                color: "transparent"
                            }

                            Rectangle {
                                id: centerCenter

                                property bool hover: keyboardMode ? currentIndex === 5 : centerC.containsMouse

                                layer.enabled: true
                                layer.smooth: true
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                color: "transparent"

                                RowLayout {
                                    z: 3
                                    spacing: 40
                                    anchors.centerIn: parent

                                    Text {
                                        opacity: centerCenter.hover ? 1 : 0.5
                                        text: "Terminate"
                                        font.pixelSize: 12
                                        font.family: "Rajdhani"
                                        color: Colors.greyx
                                        font.bold: true
                                        font.capitalization: Font.AllUppercase
                                        Layout.alignment: Qt.AlignHCenter
                                    }

                                    Text {
                                        opacity: centerCenter.hover ? 1 : 0.5
                                        text: "PixelRec"
                                        font.pixelSize: 12
                                        font.family: "Rajdhani"
                                        color: Colors.greyx
                                        font.bold: true
                                        font.capitalization: Font.AllUppercase
                                        Layout.alignment: Qt.AlignHCenter
                                    }

                                }

                                MouseArea {
                                    id: centerC

                                    anchors.fill: parent
                                    hoverEnabled: true
                                    cursorShape: Qt.PointingHandCursor
                                    onEntered: {
                                        keyboardMode = false;
                                        currentIndex = 5;
                                        hoverSound.play();
                                    }
                                    onClicked: rootScope.triggerButton(5)
                                }

                                Rectangle {
                                    width: 192
                                    height: 190
                                    color: "transparent"
                                    anchors.verticalCenter: parent.verticalCenter
                                    anchors.horizontalCenter: parent.horizontalCenter

                                    ChevCenterButton {
                                        z: 2
                                        btnWidth: parent.width
                                        height: 180
                                        fillStart: centerTop.hover ? Colors.redx30 : Colors.darkredx
                                        fillEnd: centerTop.hover ? Colors.darkredx : Colors.darkredx
                                        btnBorder: centerTop.hover ? Colors.redx30 : Colors.redx30
                                        btnStroke: 2
                                    }

                                    ChevCenterButton {
                                        z: 1
                                        btnWidth: parent.width
                                        height: 180
                                        fillStart: Colors.darkbluex
                                        fillEnd: Colors.darkbluex
                                        btnBorder: Colors.darkbluex
                                        btnStroke: 2
                                    }

                                    ChevCenterBracket {
                                        bracketWidth: 60
                                        bracketHeight: 30
                                        bracketColor: centerCenter.hover ? Colors.darkredx : Colors.darkredx
                                        strokeColor: centerCenter.hover ? Colors.redx30 : Colors.redx30
                                        strokeWidth: 1
                                        anchors.top: parent.top
                                        anchors.topMargin: centerCenter.hover ? 30 : 35
                                        anchors.horizontalCenter: parent.horizontalCenter

                                        Behavior on anchors.topMargin {
                                            NumberAnimation {
                                                duration: 500
                                                easing.type: Easing.InOutQuad
                                            }

                                        }

                                    }

                                    ChevCenterBracket {
                                        bracketWidth: 60
                                        bracketHeight: 30
                                        bracketColor: centerCenter.hover ? Colors.darkredx : Colors.darkredx
                                        strokeColor: centerCenter.hover ? Colors.redx30 : Colors.redx30
                                        strokeWidth: 1
                                        anchors.bottom: parent.bottom
                                        anchors.bottomMargin: centerCenter.hover ? 20 : 15
                                        anchors.horizontalCenter: parent.horizontalCenter

                                        Behavior on anchors.bottomMargin {
                                            NumberAnimation {
                                                duration: 500
                                                easing.type: Easing.InOutQuad
                                            }

                                        }

                                    }

                                }

                                layer.effect: DropShadow {
                                    source: centerCenter
                                    horizontalOffset: 0
                                    verticalOffset: 0
                                    samples: centerCenter.hover ? 10 : 5
                                    radius: centerCenter.hover ? 10 : 5
                                    color: centerCenter.hover ? Colors.redx30 : Colors.redx10
                                }

                            }

                            Rectangle {
                                Layout.fillWidth: true
                                height: 20
                                color: "transparent"
                            }

                            Rectangle {
                                id: centerBottom

                                property bool hover: keyboardMode ? currentIndex === 6 : centerB.containsMouse

                                layer.enabled: true
                                layer.smooth: true
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                color: "transparent"

                                Rectangle {
                                    anchors.bottom: parent.bottom
                                    anchors.bottomMargin: 5
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    width: 172
                                    height: 111
                                    color: "transparent"

                                    ChevDownButton {
                                        z: 2
                                        shapeWidth: parent.width
                                        shapeHeight: parent.height
                                        strokeWidth: 2
                                        fillStart: centerBottom.hover ? Colors.darkredx : Colors.darkredx
                                        fillEnd: centerBottom.hover ? Colors.redx30 : Colors.darkredx
                                        strokeColor: centerBottom.hover ? Colors.redx30 : Colors.redx30
                                    }

                                    ChevDownButton {
                                        z: 1
                                        shapeWidth: parent.width
                                        shapeHeight: parent.height
                                        strokeWidth: 2
                                        fillStart: Colors.darkbluex
                                        fillEnd: Colors.darkbluex
                                        strokeColor: Colors.darkbluex
                                    }

                                    ColumnLayout {
                                        z: 3
                                        spacing: 5
                                        anchors.horizontalCenter: parent.horizontalCenter
                                        anchors.verticalCenter: parent.verticalCenter

                                        Text {
                                            opacity: centerBottom.hover ? 1 : 0.5
                                            text: "PixelRec"
                                            font.pixelSize: 12
                                            font.family: "Rajdhani"
                                            color: Colors.greyx
                                            font.bold: true
                                            font.capitalization: Font.AllUppercase
                                            Layout.alignment: Qt.AlignHCenter
                                        }

                                        Image {
                                            width: 20
                                            height: 20
                                            opacity: centerBottom.hover ? 1 : 0.5
                                            Layout.alignment: Qt.AlignHCenter
                                            source: "../assets/icons/screenC.png"
                                            fillMode: Image.PreserveAspectFit
                                        }

                                        Text {
                                            opacity: centerBottom.hover ? 1 : 0.5
                                            text: "Screen"
                                            font.pixelSize: 12
                                            font.family: "Rajdhani"
                                            color: Colors.greyx
                                            font.bold: true
                                            font.capitalization: Font.AllUppercase
                                            Layout.alignment: Qt.AlignHCenter
                                        }

                                    }

                                }

                                Rectangle {
                                    width: 55
                                    height: 8
                                    anchors.bottom: parent.bottom
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    anchors.bottomMargin: 109
                                    color: "transparent"

                                    Text {
                                        text: "slurp nodes"
                                        font.pixelSize: 7
                                        font.family: "Rajdhani"
                                        color: Colors.redx
                                        anchors.horizontalCenter: parent.horizontalCenter
                                        font.capitalization: Font.AllUppercase
                                    }

                                }

                                Rectangle {
                                    width: 45
                                    height: 8
                                    color: "transparent"
                                    anchors.bottom: parent.bottom
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    anchors.bottomMargin: centerBottom.hover ? 2 : 5

                                    ChevDownBracket {
                                        shapeWidth: parent.width
                                        shapeHeight: parent.height
                                        strokeWidth: 1.2
                                        fillColor: centerBottom.hover ? Colors.redx30 : Colors.darkredx
                                        strokeColor: centerBottom.hover ? Colors.redx30 : Colors.redx30
                                    }

                                    Behavior on anchors.bottomMargin {
                                        NumberAnimation {
                                            duration: 500
                                            easing.type: Easing.InOutQuad
                                        }

                                    }

                                }

                                MouseArea {
                                    id: centerB

                                    anchors.fill: parent
                                    hoverEnabled: true
                                    cursorShape: Qt.PointingHandCursor
                                    onEntered: {
                                        keyboardMode = false;
                                        currentIndex = 6;
                                        hoverSound.play();
                                    }
                                    onClicked: rootScope.triggerButton(6)
                                }

                                layer.effect: DropShadow {
                                    source: centerBottom
                                    horizontalOffset: 0
                                    verticalOffset: 0
                                    samples: centerBottom.hover ? 10 : 5
                                    radius: centerBottom.hover ? 10 : 5
                                    color: centerBottom.hover ? Colors.redx30 : Colors.redx10
                                }

                            }

                        }

                    }

                }

            }

        }

    }

}
