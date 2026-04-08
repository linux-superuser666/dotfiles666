import QtQuick
import QtQuick.Layouts
import qs.components.styles
import qs.components.texts

GridLayout {
    id: root

    property bool stateActive: false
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

    columns: 1
    rows: modelData.length
    rowSpacing: 0
    columnSpacing: 0

    Timer {
        interval: 2000
        running: root.stateActive
        repeat: root.stateActive
        onTriggered: {
            root.activeModel = root.shuffleArray(root.modelData);
        }
    }

    Repeater {
        model: root.activeModel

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
