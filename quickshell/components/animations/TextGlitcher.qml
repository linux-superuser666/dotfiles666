import QtQuick
import qs.components.styles
import qs.components.texts

Item {
    id: root

    property string displayText: "SCREEN HAS BEEN LOCKED"
    property bool runGlitch: true
    property string glitchWight: "bold"
    property int glitchX: 0
    property int glitchY: 0
    property int displaySize: Texts.xxxl
    property real flicker: 1

    width: 300
    height: 40

    Timer {
        id: glitchTimer

        interval: 90
        running: root.runGlitch
        repeat: true
        onTriggered: {
            // random horizontal glitch
            glitchX = Math.floor(Math.random() * 8) - 4;
            // random vertical glitch
            glitchY = Math.floor(Math.random() * 4) - 2;
            // flicker
            flicker = 0.85 + Math.random() * 0.15;
            // randomize speed
            interval = 60 + Math.random() * 140;
        }
    }

    // CYAN layer
    Rajdhani {
        anchors.centerIn: parent
        anchors.horizontalCenterOffset: root.glitchX
        anchors.verticalCenterOffset: root.glitchY
        text: root.displayText
        uppercase: true
        fontWeight: root.glitchWight
        size: root.displaySize
        color: Colors.greyx40
        opacity: 0.7 * root.flicker
    }

    // YELLOW layer
    Rajdhani {
        anchors.centerIn: parent
        anchors.horizontalCenterOffset: -root.glitchX
        anchors.verticalCenterOffset: -root.glitchY
        text: root.displayText
        uppercase: true
        fontWeight: root.glitchWight
        size: root.displaySize
        color: Colors.yellow_goldx30
        opacity: 0.7 * root.flicker
    }

    // MAIN TEXT
    Rajdhani {
        anchors.centerIn: parent
        text: root.displayText
        uppercase: true
        fontWeight: root.glitchWight
        size: root.displaySize
        color: Colors.redx
        opacity: root.flicker
    }

}
