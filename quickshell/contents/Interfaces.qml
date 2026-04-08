import Qt5Compat.GraphicalEffects
import QtMultimedia
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Services.Pipewire
import Quickshell.Wayland
import Quickshell.Widgets
import qs.components.animations
import qs.components.borders
import qs.components.brackets
import qs.components.buttons
import qs.components.cells
import qs.components.decorations
import qs.components.fills
import qs.components.icons
import qs.components.presets
import qs.components.sliders
import qs.components.styles
import qs.components.texts
import qs.components.toggles
import qs.panels
import qs.scripts
import qs.services
import qs.states

Rectangle {
    id: root

    property bool show: true
    property int pageWidth: 660
    property int pageHeight: 470

    visible: root.show
    Layout.fillWidth: true
    Layout.fillHeight: true
    color: "transparent"

    GridLayout {
        anchors.fill: parent
        columns: 1
        rows: 2
        rowSpacing: 0
        columnSpacing: 0

        ColumnLayout {
            Layout.preferredWidth: root.pageWidth
            Layout.preferredHeight: 410

            Rectangle {
                Layout.preferredWidth: root.pageWidth
                Layout.preferredHeight: 410
                color: "transparent"

                ColumnLayout {
                    anchors.fill: parent

                    OptionsHeader {
                        title: "Themes"
                    }

                    OptionRow {
                        title: "Presets"
                        valueText: "Cyberdeck BlackArch"
                        rowWidth: root.pageWidth
                    }

                    OptionsHeader {
                        title: "Language"
                    }

                    OptionRow {
                        title: "Presets"
                        valueText: "En/US"
                        rowWidth: root.pageWidth
                    }

                    OptionsHeader {
                        title: "HUD Visibility"
                    }

                    ColumnLayout {
                        Layout.alignment: Qt.AlignTop
                        spacing: 7

                        ToggleRow {
                            title: "System Nodes"
                            checked: OptionState.showSysNode
                            onCheckedChanged: OptionState.showSysNode = checked
                            rowWidth: root.pageWidth
                        }

                        ToggleRow {
                            title: "Hypr Nodes"
                            checked: OptionState.showHyprNode
                            onCheckedChanged: OptionState.showHyprNode = checked
                            rowWidth: root.pageWidth
                        }

                        ToggleRow {
                            title: "Access Nodes"
                            checked: OptionState.showAccsNode
                            onCheckedChanged: OptionState.showAccsNode = checked
                            rowWidth: root.pageWidth
                        }

                        ToggleRow {
                            title: "Chrono Nodes"
                            checked: OptionState.showChrNode
                            onCheckedChanged: OptionState.showChrNode = checked
                            rowWidth: root.pageWidth
                        }

                        ToggleRow {
                            title: "Scanners"
                            checked: OptionState.showScanner
                            onCheckedChanged: OptionState.showScanner = checked
                            rowWidth: root.pageWidth
                        }

                    }

                    OptionsHeader {
                        title: "Wallpaper Visibility"
                    }

                    ColumnLayout {
                        Layout.alignment: Qt.AlignTop
                        spacing: 7

                        ToggleRow {
                            title: "Dynamic Wallpaper"
                            checked: OptionState.dynamicWall
                            onCheckedChanged: {
                                if (checked)
                                    OptionState.setWallpaper("dynamic");

                            }
                            rowWidth: root.pageWidth
                        }

                        ToggleRow {
                            title: "Static Wallpaper"
                            checked: OptionState.staticWall
                            onCheckedChanged: {
                                if (checked)
                                    OptionState.setWallpaper("static");

                            }
                            rowWidth: root.pageWidth
                        }

                        ToggleRow {
                            title: "Video Wallpaper"
                            checked: OptionState.videoWall
                            onCheckedChanged: {
                                if (checked)
                                    OptionState.setWallpaper("video");

                            }
                            rowWidth: root.pageWidth
                        }

                    }

                }

            }

        }

        ColumnLayout {
            Layout.preferredWidth: root.pageWidth
            Layout.preferredHeight: 30
            spacing: 0

            Rectangle {
                Layout.preferredWidth: root.pageWidth
                Layout.preferredHeight: 30
                color: "transparent"

                CybrButton {
                    id: resetButton

                    text: "DEFAULT"
                    anchors.centerIn: parent
                    btnColor: Colors.blackx80
                    borderColor: Colors.redx40
                    textColor: Colors.redx
                    btnWidth: 120
                    btnHeight: 25

                    MouseArea {
                        anchors.fill: parent
                        onClicked: console.log("reset setting")
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                    }

                }

            }

        }

    }

}
