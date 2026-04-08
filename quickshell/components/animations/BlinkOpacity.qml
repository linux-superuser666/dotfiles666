import QtQuick

Item {

    SequentialAnimation on opacity {
        id: blinkAnimation

        loops: Animation.Infinite
        running: centerBottom.hover

        NumberAnimation {
            to: 0
            duration: 500
            easing.type: Easing.InOutQuad
        }

        NumberAnimation {
            to: 1
            duration: 500
            easing.type: Easing.InOutQuad
        }

    }

}
