import Qt5Compat.GraphicalEffects
import QtMultimedia
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Services.Notifications
import Quickshell.Wayland
import qs.components.cells
import qs.components.icons
import qs.components.styles
import qs.components.texts
import qs.states

PanelWindow {
    id: root

    required property NotificationServer notificationServer
    required property var screen
    property bool anyPanelActive: NotifyState.notificationActive
    property real shakeOffset: 0
    property real connectionWidth: 0
    property real contentWidth: 0
    property real binHeight: 0

    visible: anyPanelActive || openAnim.running || closeAnim.running
    screen: screen
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Top
    implicitWidth: 320
    implicitHeight: 220
    onAnyPanelActiveChanged: {
        if (anyPanelActive) {
            binHeight = 0;
            connectionWidth = 0;
            contentWidth = 0;
            closeAnim.stop();
            fxIn.play();
            openAnim.start();
        } else {
            openAnim.stop();
            fxOut.play();
            closeAnim.start();
        }
    }

    margins {
        bottom: 50
        left: 20
    }

    SequentialAnimation {
        id: openAnim

        onStopped: {
            shakeAnim.start();
        }

        PropertyAnimation {
            target: root
            property: "binHeight"
            to: 100
            duration: 300
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: root
            property: "connectionWidth"
            to: 250
            duration: 300
            easing.type: Easing.OutCubic
        }

        PropertyAnimation {
            target: root
            property: "contentWidth"
            to: 280
            duration: 300
            easing.type: Easing.OutCubic
        }

    }

    SequentialAnimation {
        id: closeAnim

        PropertyAnimation {
            target: root
            property: "contentWidth"
            to: 0
            duration: 300
        }

        PropertyAnimation {
            target: root
            property: "connectionWidth"
            to: 0
            duration: 300
        }

        PropertyAnimation {
            target: root
            property: "binHeight"
            to: 0
            duration: 300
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

    SoundEffect {
        id: fxOut

        source: "../assets/fx/hover.wav"
        volume: 0.5
    }

    SoundEffect {
        id: fxIn

        source: "../assets/fx/hover.wav"
        volume: 0.5
    }

    ListModel {
        id: notifModel

        onCountChanged: {
            if (count > 0)
                NotifyState.showNotification();
            else
                NotifyState.hideNotification();
        }
    }

    Connections {
        function onNotification(notification) {
            notifModel.insert(0, {
                "summary": notification.summary,
                "body": notification.body,
                "image": notification.image ?? "",
                "appIcon": notification.appIcon ?? "",
                "icon": notification.icon ?? "",
                "appName": notification.appName ?? "System",
                "desktopEntry": notification.desktopEntry ?? ""
            });
            NotifyState.showNotification();
        }

        target: notificationServer
    }

    anchors {
        left: true
        bottom: true
    }

    RowLayout {
        id: mainRow

        anchors.top: parent.top
        anchors.left: parent.left
        anchors.topMargin: 0
        anchors.leftMargin: 1 + root.shakeOffset

        Rectangle {
            Layout.preferredWidth: 25
            Layout.alignment: Qt.AlignTop
            color: "transparent"
            height: 100

            ColumnLayout {
                spacing: 3

                BinLinesState {
                    animate: anyPanelActive
                }

                Rectangle {
                    width: 25
                    height: 40
                    color: "transparent"

                    Image {
                        width: 24
                        height: 40
                        fillMode: Image.PreserveAspectFit
                        source: "../assets/icons/dbusmsg.png"
                    }

                }

            }

        }

        Rectangle {
            width: 400
            height: 285
            color: "transparent"

            ColumnLayout {
                spacing: 3

                Rectangle {
                    height: 10
                    width: root.connectionWidth
                    clip: true
                    color: "transparent"

                    Orbitron {
                        text: "CONNECTION_D-BUS 1.001.1"
                        size: 5
                        fontWeight: "bold"
                        uppercase: true
                        color: Colors.yellow_goldx70
                    }

                }

                Rectangle {
                    // content
                    height: 200
                    width: root.contentWidth
                    clip: true
                    color: "transparent"

                    ListView {
                        anchors.fill: parent
                        model: notifModel
                        spacing: 6
                        interactive: false

                        delegate: Rectangle {
                            id: rootDelegate

                            function resolveIcon(src) {
                                if (!src)
                                    return "";

                                if (typeof src !== "string")
                                    return "";

                                // CASE 1: pure hex color → convert to png
                                if (/^#([0-9a-fA-F]{6}|[0-9a-fA-F]{8})$/.test(src))
                                    return "file:///tmp/" + src + ".png";

                                // CASE 2: already a temp hex png
                                if (src.startsWith("file:///tmp/#"))
                                    return src;

                                // CASE 3: normal icon path / url
                                return src;
                            }

                            layer.enabled: true
                            layer.smooth: true
                            Component.onCompleted: fxIn.play()
                            width: 280
                            color: "transparent"
                            opacity: 0
                            y: -8
                            implicitHeight: content.implicitHeight + 14

                            RowLayout {
                                id: content

                                spacing: 5

                                Rectangle {
                                    id: notifImages

                                    width: 48
                                    height: 64
                                    color: "transparent"
                                    Layout.alignment: Qt.AlignTop

                                    Image {
                                        width: notifImages.implicitWidth
                                        height: notifImages.implicitHeight
                                        anchors.fill: parent
                                        fillMode: Image.PreserveAspectFit
                                        cache: false
                                        source: {
                                            var icon = rootDelegate.resolveIcon(model.image);
                                            if (icon)
                                                return icon;

                                            icon = rootDelegate.resolveIcon(model.appIcon);
                                            if (icon)
                                                return icon;

                                            icon = rootDelegate.resolveIcon(model.icon);
                                            if (icon)
                                                return icon;

                                            return "../assets/icons/dbus-msg-icon.png";
                                        }
                                    }

                                    SequentialAnimation {
                                        loops: Animation.Infinite
                                        running: true

                                        // 🔵 DETAK
                                        ParallelAnimation {
                                            NumberAnimation {
                                                target: notifImages
                                                property: "scale"
                                                to: 0.92
                                                duration: 500
                                            }

                                            NumberAnimation {
                                                target: notifImages
                                                property: "width"
                                                to: 45
                                                duration: 500
                                            }

                                        }

                                        ParallelAnimation {
                                            NumberAnimation {
                                                target: notifImages
                                                property: "scale"
                                                to: 1
                                                duration: 500
                                            }

                                            NumberAnimation {
                                                target: notifImages
                                                property: "width"
                                                to: 48
                                                duration: 500
                                            }

                                        }

                                        // ⏸️ JEDA 1 DETIK
                                        PauseAnimation {
                                            duration: 1000
                                        }

                                    }

                                }

                                ColumnLayout {
                                    Layout.fillWidth: true
                                    spacing: 4

                                    Rectangle {
                                        height: 13

                                        RowLayout {
                                            spacing: 5

                                            Text {
                                                text: "󰣇"
                                                color: Colors.yellow_goldx
                                                font.bold: true
                                                font.pixelSize: 13
                                                font.family: "Rajdhani"
                                            }

                                            Text {
                                                id: appInfo

                                                text: {
                                                    const app = model.appName ? model.appName.toLowerCase() : "";
                                                    if (app === "notify-send")
                                                        return "NEW MESSAGE";

                                                    if (model.appName && model.appName.length > 0)
                                                        return model.appName.toUpperCase();

                                                    if (model.desktopEntry && model.desktopEntry.length > 0)
                                                        return model.desktopEntry.toUpperCase();

                                                    return "NEW MESSAGE";
                                                }
                                                color: Colors.yellow_goldx
                                                font.family: "Rajdhani"
                                                font.pixelSize: 12
                                                font.bold: true
                                                layer.enabled: true
                                                layer.smooth: true

                                                layer.effect: DropShadow {
                                                    samples: 17
                                                    source: appInfo
                                                    horizontalOffset: 0
                                                    verticalOffset: 0
                                                    radius: 7
                                                    color: Colors.yellow_goldx
                                                }

                                            }

                                        }

                                    }

                                    Text {
                                        id: summaryText

                                        text: model.summary ? model.summary.toUpperCase() : ""
                                        color: Colors.greyx
                                        font.weight: Font.DemiBold
                                        font.pixelSize: 16
                                        font.family: "Rajdhani"
                                        wrapMode: Text.WordWrap
                                        layer.enabled: true
                                        layer.smooth: true

                                        layer.effect: DropShadow {
                                            samples: 17
                                            source: summaryText
                                            horizontalOffset: 0
                                            verticalOffset: 0
                                            radius: 7
                                            color: Colors.greyx
                                        }

                                    }

                                    Item {
                                        id: bodybox

                                        implicitWidth: bodyText.width + 12
                                        implicitHeight: bodyText.implicitHeight + 12
                                        clip: true
                                        layer.enabled: true
                                        layer.smooth: true

                                        NotifyCell {
                                            anchors.fill: parent
                                            boxWidth: bodybox.implicitWidth + 10
                                            boxHeight: bodybox.implicitHeight + 10
                                            bgColor: "#40423c1c"
                                            borderColor: Colors.yellow_goldx
                                            borderWidth: 1
                                        }

                                        Text {
                                            id: bodyText

                                            z: 1
                                            width: 210
                                            text: model.body ? model.body : ""
                                            color: Colors.yellow_goldx
                                            font.weight: Font.Medium
                                            topPadding: 5
                                            font.pixelSize: 16
                                            font.family: "Rajdhani"
                                            wrapMode: Text.WordWrap
                                            horizontalAlignment: Text.AlignLeft

                                            anchors {
                                                left: parent.left
                                                top: parent.top
                                                margins: 8
                                            }

                                            layer.effect: DropShadow {
                                                samples: 17
                                                source: bodyText
                                                horizontalOffset: 0
                                                verticalOffset: 0
                                                radius: 6
                                                color: Colors.yellow_goldx
                                            }

                                        }

                                        layer.effect: DropShadow {
                                            samples: 17
                                            source: bodybox
                                            horizontalOffset: 0
                                            verticalOffset: 0
                                            radius: 8
                                            color: Colors.yellow_goldx
                                        }

                                    }

                                }

                            }

                            Timer {
                                interval: 4000
                                running: true
                                onTriggered: {
                                    notifModel.remove(index);
                                    fxOut.play();
                                }
                            }

                            layer.effect: DropShadow {
                                samples: 17
                                source: rootDelegate
                                horizontalOffset: 0
                                verticalOffset: 0
                                radius: 12
                                color: Colors.blackx
                            }

                            SequentialAnimation on opacity {
                                running: true

                                PauseAnimation {
                                    duration: Math.max(0, index) * 120
                                }

                                NumberAnimation {
                                    to: 1
                                    duration: 180
                                }

                            }

                            SequentialAnimation on y {
                                running: true

                                PauseAnimation {
                                    duration: Math.max(0, index) * 120
                                }

                                NumberAnimation {
                                    to: 0
                                    duration: 180
                                }

                            }

                        }

                    }

                }

            }

        }

    }

}
