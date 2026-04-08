import QtQuick
import QtQuick.Layouts
import qs.components.animations
import qs.components.styles
import qs.components.texts

GridLayout {
    id: root

    property bool stateActive: false

    columns: 4
    columnSpacing: 40
    anchors.centerIn: parent

    Repeater {
        model: 4

        RowLayout {
            spacing: 0
            width: 300
            opacity: 0.35
            height: 768

            ColumnLayout {
                spacing: 0

                Rectangle {
                    width: 200
                    height: 20
                    color: "transparent"
                }

                Rectangle {
                    width: 200
                    height: 20
                    color: "transparent"
                    border.color: Colors.redx30

                    Rajdhani {
                        text: "syntax matrix"
                        fontWeight: "bold"
                        uppercase: true
                        pl: 3
                        anchors.verticalCenter: parent.verticalCenter
                    }

                }

                Rectangle {
                    width: 200
                    height: 20
                    color: "transparent"
                }

                Rectangle {
                    width: 200
                    height: 220
                    color: "transparent"
                    border.color: Colors.redx30
                    clip: true

                    ShortCodeColumn {
                        stateActive: root.stateActive
                    }

                }

                Rectangle {
                    width: 200
                    height: 350
                    color: "transparent"
                    border.color: Colors.redx30
                    clip: true

                    LongCodeColumn {
                        stateActive: root.stateActive
                    }

                }

                Rectangle {
                    width: 200
                    height: 20
                    color: "transparent"
                }

                Rectangle {
                    width: 200
                    height: 20
                    color: "transparent"
                    border.color: Colors.redx30

                    Rajdhani {
                        text: "syntax matrix"
                        fontWeight: "bold"
                        uppercase: true
                        pl: 3
                        anchors.verticalCenter: parent.verticalCenter
                    }

                }

                Rectangle {
                    width: 200
                    height: 20
                    color: "transparent"
                }

            }

            Rectangle {
                width: 50
                height: 768
                color: "transparent"
                border.color: Colors.redx30
                clip: true

                ScrollColumnUp {
                }

            }

            Rectangle {
                width: 50
                height: 768
                color: "transparent"
                border.color: Colors.redx30
                clip: true

                ScrollColumnDown {
                }

            }

        }

    }

}
