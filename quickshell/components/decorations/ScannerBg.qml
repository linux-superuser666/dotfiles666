import QtQuick
import QtQuick
import QtQuick.Layouts
import QtQuick.Shapes
import Quickshell
import qs.components.styles

Rectangle {
    id: root

    property int boxY: 3
    property color bgColor: Colors.redx40

    color: "transparent"
    width: 7
    clip: true
    height: 768

    ColumnLayout {
        Repeater {
            model: 12

            Rectangle {
                id: elements

                color: "transparent"
                width: 7
                height: 60

                ColumnLayout {
                    Layout.alignment: Qt.AlignCenter
                    //anchors.horizontalCenter: parent.horizontalCenter
                    spacing: 2

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            width: 1
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            width: 3
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            width: 1
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            width: 3
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            width: 2
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            width: 2
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            width: 2
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            width: 2
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            width: 3
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            width: 1
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            width: 2
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            width: 2
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            width: 1
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            width: 3
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            width: 1
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            width: 3
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            width: 2
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            width: 2
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            width: 2
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            width: 2
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            width: 3
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            width: 1
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            width: 2
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            width: 2
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                    RowLayout {
                        spacing: 1

                        Rectangle {
                            width: 1
                            height: root.boxY
                            color: root.bgColor
                        }

                        Rectangle {
                            width: 3
                            height: root.boxY
                            color: root.bgColor
                        }

                    }

                }

            }

        }

    }

}
