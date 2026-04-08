import Qt5Compat.GraphicalEffects
import QtMultimedia
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
import qs.components.animations
import qs.components.buttons
import qs.components.cells
import qs.components.icons
import qs.components.styles
import qs.components.texts
import qs.services
import qs.states

PanelWindow {
    id: root

    required property var screen
    property var modelData

    screen: screen
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Top
    implicitWidth: 400
    implicitHeight: 53

    PacmanSync {
        id: updates

        onUpdated: function(count) {
            //  console.log("UPDATE COUNT:", count);
            updateCount.text = count;
        }
    }

    anchors {
        bottom: true
        left: true
    }

    margins {
        left: 20
        bottom: 3
    }

    Rectangle {
        id: originLeft

        visible: OptionState.showAccsNode
        color: "transparent"
        anchors.fill: parent
        width: root.width
        height: root.height

        RowLayout {
            anchors.fill: parent
            spacing: 2

            Rectangle {
                height: root.height
                Layout.preferredWidth: 25
                Layout.alignment: Qt.AlignTop
                color: "transparent"

                ColumnLayout {
                    spacing: 3

                    BinLines {
                    }

                    Rectangle {
                        width: 25
                        height: 28
                        color: "transparent"

                        Image {
                            width: 20
                            height: 25
                            fillMode: Image.PreserveAspectFit
                            source: "../assets/icons/qs-ico.png"
                        }

                    }

                }

            }

            Rectangle {
                Layout.fillWidth: true
                height: root.height
                //border.color: Colors.redx40
                Layout.alignment: Qt.AlignTop | Qt.AlignLeft
                color: "transparent"

                ColumnLayout {
                    // ⬅️ CONTENT

                    anchors.fill: parent
                    spacing: 0

                    Rectangle {
                        color: "transparent"
                        width: 380
                        height: 5

                        Orbitron {
                            id: accessnodes

                            text: "access nodes 894.33"
                            size: 5
                            fontWeight: "bold"
                            uppercase: true
                            color: Colors.yellow_goldx70
                            layer.enabled: true
                            layer.smooth: true

                            layer.effect: DropShadow {
                                samples: 17
                                source: accessnodes
                                horizontalOffset: 0
                                verticalOffset: 0
                                radius: 7
                                color: Colors.yellow_goldx
                            }

                        }

                    }

                    Rectangle {
                        width: 380
                        height: 48
                        color: "transparent"
                        // border.color: Colors.redx30
                        Layout.alignment: Qt.AlignBottom | Qt.AlignLeft

                        RowLayout {
                            anchors.left: parent.left
                            anchors.bottom: parent.bottom
                            spacing: 10

                            MsgNodes {
                                id: updateCount

                                property bool hover: msgHover.containsMouse

                                openHover: updateCount.hover ? 2 : 1
                                borderW: 1
                                bracketC: updateCount.hover ? Colors.greyx80 : Colors.redx80
                                borderC: updateCount.hover ? Colors.greyx80 : Colors.redx80
                                shadowColor: updateCount.hover ? Colors.greyx80 : Colors.redx80
                                text: updates.count
                                count: text !== "0"

                                MouseArea {
                                    id: msgHover

                                    anchors.fill: parent
                                    hoverEnabled: true
                                    acceptedButtons: Qt.LeftButton | Qt.RightButton
                                    cursorShape: Qt.PointingHandCursor
                                    onPressed: (mouse) => {
                                        if (mouse.button === Qt.RightButton)
                                            NotifyState.showNotifyPopup();
                                        else if (mouse.button === Qt.LeftButton)
                                            NotifyState.toggleNotifyStackPanel();
                                    }
                                }

                            }

                            RadioNodes {
                                id: radioNodes

                                property bool hover: radioHover.containsMouse

                                openHover: radioNodes.hover ? 2 : 1
                                borderW: 1
                                barC: radioNodes.hover ? Colors.greyx80 : Colors.redx80
                                stateC: radioNodes.hover ? Colors.greyx80 : Colors.redx80
                                bracketC: radioNodes.hover ? Colors.greyx80 : Colors.redx80
                                borderC: radioNodes.hover ? Colors.greyx80 : Colors.redx80
                                shadowColor: radioNodes.hover ? Colors.greyx80 : Colors.redx80
                                text: updates.count

                                MouseArea {
                                    id: radioHover

                                    anchors.fill: parent
                                    hoverEnabled: true
                                    acceptedButtons: Qt.LeftButton | Qt.RightButton
                                    cursorShape: Qt.PointingHandCursor
                                    onPressed: (mouse) => {
                                        if (mouse.button === Qt.RightButton)
                                            RadioStationState.showRadioPopup();
                                        else if (mouse.button === Qt.LeftButton)
                                            RadioStationState.toggleRadioStation();
                                    }
                                }

                            }

                            Rectangle {
                                width: 42
                                height: 48
                                color: "transparent"

                                DiskNodes {
                                    //count: text !== "0"

                                    id: diskNodes

                                    property bool hover: diskHover.containsMouse

                                    openHover: diskNodes.hover ? 2 : 1
                                    borderW: 1
                                    fillGradi: diskNodes.hover ? Colors.redx30 : Colors.redx30
                                    bracketC: diskNodes.hover ? Colors.greyx80 : Colors.redx80
                                    borderC: diskNodes.hover ? Colors.greyx80 : Colors.redx80
                                    shadowColor: diskNodes.hover ? Colors.greyx80 : Colors.redx80
                                    text: ""

                                    MouseArea {
                                        id: diskHover

                                        anchors.fill: parent
                                        hoverEnabled: true
                                        acceptedButtons: Qt.LeftButton | Qt.RightButton
                                        cursorShape: Qt.PointingHandCursor
                                        onPressed: (mouse) => {
                                            if (mouse.button === Qt.RightButton)
                                                DiskState.showDiskPopup();
                                            else if (mouse.button === Qt.LeftButton)
                                                DiskState.toggleDiskPanel();
                                        }
                                    }

                                }

                            }

                            Rectangle {
                                width: 42
                                height: 48
                                color: "transparent"

                                BattNodes {
                                    //count: text !== "0"

                                    id: battNodes

                                    property bool hover: battHover.containsMouse

                                    openHover: battNodes.hover ? 2 : 1
                                    borderW: 1
                                    bracketC: battNodes.hover ? Colors.greyx80 : Colors.redx80
                                    sunC: battNodes.hover ? Colors.greyx80 : Colors.redx80
                                    moonC: battNodes.hover ? Colors.greyx80 : Colors.redx80
                                    borderC: battNodes.hover ? Colors.greyx80 : Colors.redx80
                                    shadowColor: battNodes.hover ? Colors.greyx80 : Colors.redx80
                                    text: ""

                                    MouseArea {
                                        id: battHover

                                        anchors.fill: parent
                                        hoverEnabled: true
                                        acceptedButtons: Qt.LeftButton | Qt.RightButton
                                        cursorShape: Qt.PointingHandCursor
                                        onPressed: (mouse) => {
                                            if (mouse.button === Qt.RightButton)
                                                BattState.showBattPopup();
                                            else if (mouse.button === Qt.LeftButton)
                                                QuickCtrlState.toggleQuickCtrl();
                                        }
                                    }

                                }

                            }

                        }

                    }

                }

            }

        }

    }

}
