import QtQuick
import QtQuick.Layouts
import qs.components.styles

Rectangle {
    //border.color: Colors.redx40

    id: root

    width: 215
    height: 145
    color: "transparent"

    Image {
        width: root.width
        height: root.height
        anchors.bottom: parent.bottom
        source: "../../assets/images/mapworld.png"
        fillMode: Image.PreserveAspectFit
        opacity: 0.5
    }

}
