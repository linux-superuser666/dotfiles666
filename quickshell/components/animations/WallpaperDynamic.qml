import QtQuick

Item {
    id: root

    property bool playDynamic: false
    property var wallpaper: ["../../assets/wallpaper/wallpaper1.jpg", "../../assets/wallpaper/wallpaper2.jpg", "../../assets/wallpaper/wallpaper3.jpg", "../../assets/wallpaper/wallpaper4.jpg", "../../assets/wallpaper/wallpaper5.jpg"]
    property int currentIndex: 0

    anchors.fill: parent
    onPlayDynamicChanged: {
        if (playDynamic) {
            bg.opacity = 1;
            slideAnim.start();
            zoomAnim.start();
        } else {
            slideAnim.stop();
            zoomAnim.stop();
            bg.opacity = 0;
        }
    }
    Component.onCompleted: {
        if (playDynamic) {
            bg.opacity = 1;
            slideAnim.start();
            zoomAnim.start();
        }
    }

    Image {
        id: bg

        anchors.fill: parent
        source: wallpaper[currentIndex]
        fillMode: Image.PreserveAspectCrop
        opacity: 0
        scale: 1
    }

    NumberAnimation {
        id: zoomAnim

        target: bg
        property: "scale"
        from: 1
        to: 1.05
        duration: 10000
        loops: Animation.Infinite
        running: false
        easing.type: Easing.InOutQuad
    }

    SequentialAnimation {
        id: slideAnim

        running: false
        loops: Animation.Infinite

        PauseAnimation {
            duration: 10000
        }

        PropertyAnimation {
            target: bg
            property: "opacity"
            to: 0
            duration: 400
            easing.type: Easing.InOutQuad
        }

        ScriptAction {
            script: {
                currentIndex = (currentIndex + 1) % wallpaper.length;
                bg.source = wallpaper[currentIndex];
            }
        }

        PropertyAnimation {
            target: bg
            property: "opacity"
            to: 1
            duration: 400
            easing.type: Easing.InOutQuad
        }

    }

    Behavior on opacity {
        NumberAnimation {
            duration: 400
            easing.type: Easing.InOutQuad
        }

    }

}
