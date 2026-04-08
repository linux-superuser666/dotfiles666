import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import qs.components.animations
import qs.components.fills
import qs.components.icons
import qs.components.styles
import qs.components.texts
import qs.panels
import qs.states

PanelWindow {
    id: root

    required property var screen

    screen: screen
    visible: true
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Bottom

    Image {
        z: 1
        anchors.centerIn: parent
        width: root.width
        opacity: 1
        visible: OptionState.staticWall
        height: root.height
        source: "../assets/wallpaper/wallpaper4.jpg"
        fillMode: Image.PreserveAspectFit
    }

    anchors {
        top: true
        bottom: true
        left: true
        right: true
    }

    Rectangle {
        z: 2
        width: root.width
        height: root.height
        color: Colors.blackx
        opacity: 1
        visible: OptionState.videoWall

        WallpaperVideo {
            playWallVideo: OptionState.videoWall
        }

    }

    Rectangle {
        z: 2
        width: root.width
        height: root.height
        color: Colors.blackx
        opacity: 1
        visible: OptionState.dynamicWall

        WallpaperDynamic {
            playDynamic: OptionState.dynamicWall
            visible: OptionState.dynamicWall
        }

    }

    Rectangle {
        z: 3
        color: Colors.blackx80
        opacity: 0.7
        width: root.width
        height: root.height

        RowLayout {
            visible: OptionState.showScanner
            anchors.fill: parent
            spacing: 0

            ScannerLeft {
                playScanner: OptionState.showScanner
            }

            FillX {
            }

            ScannerRight {
                playScanner: OptionState.showScanner
            }

        }

    }

}
