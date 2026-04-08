import QtQuick
import QtQuick.Layouts
import Quickshell
import qs.components.styles
import qs.components.texts

Item {
    id: root

    property int iconWidth: 20
    property int iconHeight: 33

    width: root.iconWidth
    height: root.iconHeight

    Rectangle {
        z: 2
        width: 14
        height: 26
        anchors.top: parent.top
        anchors.left: parent.left
        color: "transparent"

        Rectangle {
            width: 14
            height: 26
            color: "transparent"
            border.color: Colors.redx70
            border.width: 1
        }

        ColumnLayout {
            spacing: 0

            Rectangle {
                width: 14
                height: 16
                color: "transparent"
            }

            RowLayout {
                spacing: 0

                Rectangle {
                    width: 7
                    height: 10
                    border.color: Colors.redx40
                    border.width: 1
                    color: Colors.redx70

                    ColumnLayout {
                        spacing: 0

                        Rectangle {
                            width: 7
                            height: 4
                            border.color: Colors.redx40
                            border.width: 1
                            color: Colors.redx30
                        }

                        Rectangle {
                            width: 7
                            height: 4
                            border.color: Colors.redx70
                            border.width: 1
                            color: Colors.redx30
                        }

                    }

                }

                Rectangle {
                    width: 7
                    height: 10
                    border.color: Colors.redx40
                    border.width: 1
                    color: Colors.redx30

                    ColumnLayout {
                        spacing: 0

                        Rectangle {
                            width: 7
                            height: 4
                            border.color: Colors.redx40
                            border.width: 1
                            color: Colors.redx70
                        }

                        Rectangle {
                            width: 7
                            height: 4
                            border.color: Colors.redx70
                            border.width: 1
                            color: Colors.redx70
                        }

                    }

                }

            }

        }

    }

    Rectangle {
        z: 1
        width: 15
        height: 15
        anchors.bottom: parent.bottom
        anchors.right: parent.right
        border.color: Colors.redx70
        border.width: 1
        radius: 100
        color: "transparent"

        Rectangle {
            width: 14 - 5
            anchors.centerIn: parent
            height: 14 - 5
            border.color: Colors.redx70
            border.width: 1
            radius: 100
            color: "transparent"

            Rectangle {
                width: 8 - 5
                anchors.centerIn: parent
                height: 8 - 5
                border.color: Colors.redx70
                border.width: 1
                radius: 100
                color: "transparent"
            }

        }

    }

}
