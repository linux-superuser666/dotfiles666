import Qt5Compat.GraphicalEffects
import QtMultimedia
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Shapes
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Services.Pam
import Quickshell.Wayland
import Quickshell.Widgets
import qs.components.actions
import qs.components.animations
import qs.components.borders
import qs.components.brackets
import qs.components.buttons
import qs.components.decorations
import qs.components.fills
import qs.components.icons
import qs.components.presets
import qs.components.sliders
import qs.components.styles
import qs.components.texts
import qs.components.toggles
import qs.states

GridLayout {
    id: root

    property bool stateActive: false

    columns: 5
    rows: 1
    anchors.centerIn: parent
    rowSpacing: 0
    columnSpacing: 40

    ColumnLayout {
        Layout.preferredWidth: 30
        Layout.preferredHeight: 768
        spacing: 0
    }

    Repeater {
        model: 4

        Rectangle {
            z: 10
            opacity: 0.3
            Layout.preferredWidth: 300
            Layout.preferredHeight: 768
            color: "transparent"

            Rectangle {
                z: 12
                width: 200
                height: 82
                color: "black"

                ColumnLayout {
                    Layout.preferredWidth: 200
                    Layout.preferredHeight: 82
                    spacing: 0

                    Rectangle {
                        Layout.alignment: Qt.AlignTop
                        Layout.preferredWidth: 200
                        Layout.preferredHeight: 30
                        color: "transparent"
                    }

                    Rectangle {
                        Layout.alignment: Qt.AlignTop
                        Layout.preferredWidth: 200
                        Layout.preferredHeight: 22
                        color: "transparent"
                        border.color: Colors.redx30

                        Rajdhani {
                            anchors.verticalCenter: parent.verticalCenter
                            size: 16
                            fontWeight: "bold"
                            text: "BREACHING"
                        }

                    }

                    Rectangle {
                        Layout.alignment: Qt.AlignTop
                        Layout.preferredWidth: 200
                        Layout.preferredHeight: 30
                        color: "transparent"
                    }

                }

            }

            GridLayout {
                z: 11
                columns: 3
                rows: 1
                rowSpacing: 0
                columnSpacing: 0

                ColumnLayout {
                    Layout.preferredWidth: 150
                    Layout.preferredHeight: 768
                    spacing: 0

                    Rectangle {
                        Layout.alignment: Qt.AlignTop
                        Layout.fillWidth: true
                        Layout.preferredHeight: 30
                        color: "black"
                    }

                    Rectangle {
                        Layout.alignment: Qt.AlignTop
                        Layout.fillWidth: true
                        Layout.preferredHeight: 22
                        color: "black"
                    }

                    Rectangle {
                        Layout.alignment: Qt.AlignTop
                        Layout.fillWidth: true
                        Layout.preferredHeight: 30
                        color: "black"
                    }

                    Rectangle {
                        Layout.alignment: Qt.AlignTop
                        Layout.fillWidth: true
                        Layout.preferredHeight: 220
                        color: "transparent"
                        border.color: Colors.redx30

                        GridLayout {
                            id: shortCode

                            property var activeModel: modelData.slice()
                            property var modelData: [{
                                "a1": "DFRE",
                                "a2": "1 1 11 1111 11",
                                "b1": "7968",
                                "b2": "              ",
                                "c": "    "
                            }, {
                                "a1": "  3456",
                                "a2": "1 1 11 1111 ",
                                "b1": "TDF7",
                                "b2": "              ",
                                "c": "    "
                            }, {
                                "a1": "DFRE",
                                "a2": "1 1 11 1111 ",
                                "b1": "7968",
                                "b2": "              ",
                                "c": "    "
                            }, {
                                "a1": "  3456",
                                "a2": "1 1 11 1111 ",
                                "b1": "TDF7",
                                "b2": "              ",
                                "c": "    "
                            }, {
                                "a1": "  YTRU",
                                "a2": "1 1 11 11 11",
                                "b1": "D54DSS",
                                "b2": "1 1 11 111 111",
                                "c": "HY   "
                            }, {
                                "a1": "  56DF",
                                "a2": "1 1 11 11 11",
                                "b1": "YTUSD",
                                "b2": "              ",
                                "c": "    "
                            }, {
                                "a1": "YTRU",
                                "a2": "1 1 11 11 11",
                                "b1": "LKLHJF",
                                "b2": "1 1 11 111 111   ",
                                "c": "78"
                            }, {
                                "a1": "YTRU",
                                "a2": "1 1 11 11 11",
                                "b1": "DSYTFS",
                                "b2": "1 1 11 111 111",
                                "c": "CK   "
                            }, {
                                "a1": "FHTC",
                                "a2": "1 1 11 11 11",
                                "b1": "7968",
                                "b2": "              ",
                                "c": "    "
                            }, {
                                "a1": "  RTUY",
                                "a2": "1 1 11 11 11",
                                "b1": "YUYFJ",
                                "b2": "              ",
                                "c": "    "
                            }, {
                                "a1": "DFRE",
                                "a2": "1 1 11 11 11",
                                "b1": "7968",
                                "b2": "              ",
                                "c": "    "
                            }, {
                                "a1": "  RTUY",
                                "a2": "1 1 11 11 11",
                                "b1": "7968",
                                "b2": "              ",
                                "c": "    "
                            }, {
                                "a1": "  YTRU",
                                "a2": "1 1 11 11 11",
                                "b1": "DSYTFS",
                                "b2": "     11 1 1 1   ",
                                "c": "CK   "
                            }, {
                                "a1": "OKUY",
                                "a2": " 1 1 1 111111",
                                "b1": "  SHDJFKJ",
                                "b2": " 1 1 1 111111",
                                "c": "KP "
                            }, {
                                "a1": "CKOF",
                                "a2": " 1 1 1 111111",
                                "b1": "  FHDKJFI",
                                "b2": " 1 1 1 111111",
                                "c": "HG "
                            }, {
                                "a1": "FGHY",
                                "a2": " 1 1 1 111111",
                                "b1": "  TYRDVDD",
                                "b2": " 1 1 1 111111",
                                "c": "2K "
                            }, {
                                "a1": "4673",
                                "a2": " 1 1 1 111111",
                                "b1": "  FDHTTS",
                                "b2": " 1 1 1 111111",
                                "c": "03 "
                            }, {
                                "a1": "KLID",
                                "a2": " 1 1 1 111111",
                                "b1": "  SLAKDU",
                                "b2": " 1 1 1 111111",
                                "c": "45 "
                            }, {
                                "a1": "CCID",
                                "a2": " 1 1 1 111111",
                                "b1": "  TYUDFSD",
                                "b2": " 1 1 1 111111",
                                "c": "CR "
                            }, {
                                "a1": "89d4",
                                "a2": " 1 1 1 111111",
                                "b1": "  65fG47",
                                "b2": " 1 1 1 111111",
                                "c": "GH "
                            }, {
                                "a1": "  89d4",
                                "a2": " 1 1 1 11",
                                "b1": "a8906",
                                "b2": "                   ",
                                "c": "    "
                            }]

                            function shuffleArray(array) {
                                var a = array.slice();
                                for (var i = a.length - 1; i > 0; i--) {
                                    var j = Math.floor(Math.random() * (i + 1));
                                    var temp = a[i];
                                    a[i] = a[j];
                                    a[j] = temp;
                                }
                                return a;
                            }

                            anchors.top: parent.top
                            anchors.left: parent.left
                            columns: 1
                            rows: modelData.length
                            rowSpacing: 0
                            columnSpacing: 0

                            Timer {
                                interval: 2000
                                running: root.stateActive
                                repeat: root.stateActive
                                onTriggered: {
                                    shortCode.activeModel = shortCode.shuffleArray(shortCode.modelData);
                                }
                            }

                            Repeater {
                                model: shortCode.activeModel

                                RowLayout {
                                    Layout.preferredWidth: 150
                                    Layout.preferredHeight: 10
                                    spacing: 10

                                    RowLayout {
                                        spacing: 0
                                        Layout.alignment: Qt.AlignLeft
                                        Layout.fillWidth: true
                                        Layout.fillHeight: true

                                        Rajdhani {
                                            size: 8
                                            Layout.alignment: Qt.AlignLeft
                                            fontWeight: "bold"
                                            color: Colors.yellow_goldx80
                                            text: modelData.a1
                                        }

                                        Rajdhani {
                                            Layout.alignment: Qt.AlignLeft
                                            fontWeight: "bold"
                                            color: Colors.yellow_goldx40
                                            size: 8
                                            text: modelData.a2
                                        }

                                    }

                                    RowLayout {
                                        spacing: 0
                                        Layout.fillWidth: true
                                        Layout.fillHeight: true

                                        Rajdhani {
                                            fontWeight: "bold"
                                            Layout.alignment: Qt.AlignLeft
                                            color: Colors.yellow_goldx80
                                            size: 8
                                            text: modelData.b1
                                        }

                                        Rajdhani {
                                            fontWeight: "bold"
                                            size: 8
                                            Layout.alignment: Qt.AlignLeft
                                            color: Colors.yellow_goldx40
                                            text: modelData.b2
                                        }

                                    }

                                    Rajdhani {
                                        fontWeight: "bold"
                                        size: 8
                                        Layout.alignment: Qt.AlignLeft
                                        color: Colors.yellow_goldx80
                                        text: modelData.c
                                    }

                                }

                            }

                        }

                    }

                    Rectangle {
                        Layout.alignment: Qt.AlignTop
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        color: "transparent"
                        border.color: Colors.redx30

                        ColumnLayout {
                            id: longCode

                            property var texts: ["#include <iostream>", "#include <vector>", "using namespace std;", "int main() {", "    vector<int> numbers;", "    numbers.push_back(10);", "    numbers.push_back(20);", "    numbers.push_back(30);", "    int sum = 0;", "    for(int i = 0; i < numbers.size(); i++) {", "        cout << numbers[i] << endl;}", "    for(int n : numbers) {sum += n;}", "    if(sum > 0) {", "        cout << \"Total: \" << sum << endl;}", "    int maxValue = numbers[0];", "    for(int n : numbers) {", "        if(n > maxValue) maxValue = n;}", "    cout << \"Max: \" << maxValue << endl;", "    bool running = true;", "    while(running) {running = false;}", "    return 0;", "}"]
                            property int highlightIndex: -1

                            width: 150
                            spacing: 2

                            Repeater {
                                model: longCode.texts.length

                                Rectangle {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 14
                                    color: index === longCode.highlightIndex ? Colors.yellow_goldx70 : "transparent"

                                    Rajdhani {
                                        anchors.verticalCenter: parent.verticalCenter
                                        fontWeight: "bold"
                                        color: index === longCode.highlightIndex ? Colors.blackx : Colors.redx
                                        size: 8
                                        text: longCode.texts[index]
                                    }

                                    Behavior on color {
                                        ColorAnimation {
                                            duration: 250
                                        }

                                    }

                                }

                            }

                            Timer {
                                interval: 2000
                                running: root.stateActive
                                repeat: root.stateActive
                                onTriggered: {
                                    longCode.highlightIndex++;
                                    if (longCode.highlightIndex >= longCode.texts.length)
                                        longCode.highlightIndex = 0;

                                }
                            }

                        }

                    }

                    Rectangle {
                        Layout.alignment: Qt.AlignTop
                        Layout.fillWidth: true
                        Layout.preferredHeight: 110
                        color: "transparent"
                    }

                }

                ColumnLayout {
                    Layout.preferredWidth: 50
                    Layout.preferredHeight: 768
                    spacing: 0

                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 82
                        color: "transparent"
                    }

                    Repeater {
                        model: 1

                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            color: "transparent"
                            border.color: Colors.redx30

                            ColumnLayout {
                                id: textsfirstx

                                property var textsfirst: ["10 01 SA8D 101", "10 01 HFKD 101", "10 01 KJEN 101", "10 01 CCID 101", "10 01 DDIK 101", "10 01 TYRC 101", "10 01 CDBG 101", "10 01 LOKI 101", "10 01 CYBR 101", "10 01 NGHV 101", "10 01 NYPO 101", "10 01 BHGN 101", "10 01 786C 101", "10 01 34NH 101", "10 01 567C 101", "10 01 BGHF 101", "10 01 UIDT 101", "         3HJYT 001", "10 01 HYUI 001", "10 01 CICI 001", "10 01 LOIK 001", "10 01 SA8D 101", "10 01 HFKD 101", "10 01 KJEN 101", "10 01 CCID 101", "10 01 DDIK 101", "10 01 TYRC 101", "10 01 CDBG 101", "10 01 LOKI 101", "10 01 CYBR 101", "10 01 NGHV 101", "10 01 NYPO 101", "10 01 BHGN 101", "10 01 786C 101", "10 01 34NH 101", "10 01 567C 101", "10 01 BGHF 101", "10 01 UIDT 101", "         3HJYT 001", "10 01 HYUI 001", "10 01 CICI 001", "10 01 LOIK 001", "10 01 SA8D 101", "10 01 HFKD 101", "10 01 KJEN 101", "10 01 CCID 101", "10 01 DDIK 101", "10 01 TYRC 101", "10 01 CDBG 101", "10 01 LOKI 101", "10 01 CYBR 101", "10 01 NGHV 101", "10 01 NYPO 101", "10 01 BHGN 101", "10 01 786C 101", "10 01 34NH 101", "10 01 567C 101", "10 01 BGHF 101", "10 01 UIDT 101", "         3HJYT 001", "10 01 HYUI 001", "10 01 CICI 001", "10 01 LOIK 001"]

                                y: 0
                                spacing: 0

                                Repeater {
                                    model: textsfirstx.textsfirst.length * 2

                                    Rajdhani {
                                        size: 8
                                        Layout.alignment: Qt.AlignLeft
                                        fontWeight: "bold"
                                        color: Colors.yellow_goldx30
                                        text: textsfirstx.textsfirst[index % textsfirstx.textsfirst.length]
                                    }

                                }

                                NumberAnimation on y {
                                    from: 0
                                    to: -300
                                    duration: 12000
                                    loops: Animation.Infinite
                                }

                            }

                        }

                    }

                }

                ColumnLayout {
                    Layout.preferredWidth: 50
                    Layout.preferredHeight: 768
                    spacing: 0

                    Repeater {
                        model: 1

                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            color: "transparent"
                            border.color: Colors.redx30

                            ColumnLayout {
                                id: textsfirstxx

                                property var textsfirst: ["10 01 SA8D 101", "10 01 HFKD 101", "10 01 KJEN 101", "10 01 CCID 101", "10 01 DDIK 101", "10 01 TYRC 101", "10 01 CDBG 101", "10 01 LOKI 101", "10 01 CYBR 101", "10 01 NGHV 101", "10 01 NYPO 101", "10 01 BHGN 101", "10 01 786C 101", "10 01 34NH 101", "10 01 567C 101", "10 01 BGHF 101", "10 01 UIDT 101", "DYI 3HJYT 001", "10 01 HYUI 001", "10 01 CICI 001", "10 01 LOIK 001", "10 01 SA8D 101", "10 01 HFKD 101", "10 01 KJEN 101", "10 01 CCID 101", "10 01 DDIK 101", "10 01 TYRC 101", "10 01 CDBG 101", "10 01 LOKI 101", "10 01 CYBR 101", "10 01 NGHV 101", "10 01 NYPO 101", "10 01 BHGN 101", "10 01 786C 101", "10 01 34NH 101", "10 01 567C 101", "10 01 BGHF 101", "10 01 UIDT 101", "DYI 3HJYT 001", "10 01 HYUI 001", "10 01 CICI 001", "10 01 LOIK 001", "10 01 SA8D 101", "10 01 HFKD 101", "10 01 KJEN 101", "10 01 CCID 101", "10 01 DDIK 101", "10 01 TYRC 101", "10 01 CDBG 101", "10 01 LOKI 101", "10 01 CYBR 101", "10 01 NGHV 101", "10 01 NYPO 101", "10 01 BHGN 101", "10 01 786C 101", "10 01 34NH 101", "10 01 567C 101", "10 01 BGHF 101", "10 01 UIDT 101", "DYI 3HJYT 001", "10 01 HYUI 001", "10 01 CICI 001", "10 01 LOIK 001"]

                                y: -300
                                spacing: 0

                                Repeater {
                                    model: textsfirstxx.textsfirst.length * 2

                                    Rajdhani {
                                        size: 8
                                        Layout.alignment: Qt.AlignLeft
                                        fontWeight: "bold"
                                        color: Colors.yellow_goldx30
                                        text: textsfirstxx.textsfirst[index % textsfirstxx.textsfirst.length]
                                    }

                                }

                                NumberAnimation on y {
                                    from: -300
                                    to: 0
                                    duration: 12000
                                    loops: Animation.Infinite
                                }

                            }

                        }

                    }

                }

            }

        }

    }

}
