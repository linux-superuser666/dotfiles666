import QtQuick
import QtQuick.Layouts
import qs.components.styles
import qs.components.texts

ColumnLayout {
    id: root

    property bool stateActive: false
    property var slideUpText: ["10 01 SA8D 101", "10 01 HFKD 101", "10 01 KJEN 101", "10 01 CCID 101", "10 01 DDIK 101", "10 01 TYRC 101", "10 01 CDBG 101", "10 01 LOKI 101", "10 01 CYBR 101", "10 01 NGHV 101", "10 01 NYPO 101", "10 01 BHGN 101", "10 01 786C 101", "10 01 34NH 101", "10 01 567C 101", "10 01 BGHF 101", "10 01 UIDT 101", "         3HJYT 001", "10 01 HYUI 001", "10 01 CICI 001", "10 01 LOIK 001", "10 01 SA8D 101", "10 01 HFKD 101", "10 01 KJEN 101", "10 01 CCID 101", "10 01 DDIK 101", "10 01 TYRC 101", "10 01 CDBG 101", "10 01 LOKI 101", "10 01 CYBR 101", "10 01 NGHV 101", "10 01 NYPO 101", "10 01 BHGN 101", "10 01 786C 101", "10 01 34NH 101", "10 01 567C 101", "10 01 BGHF 101", "10 01 UIDT 101", "         3HJYT 001", "10 01 HYUI 001", "10 01 CICI 001", "10 01 LOIK 001", "10 01 SA8D 101", "10 01 HFKD 101", "10 01 KJEN 101", "10 01 CCID 101", "10 01 DDIK 101", "10 01 TYRC 101", "10 01 CDBG 101", "10 01 LOKI 101", "10 01 CYBR 101", "10 01 NGHV 101", "10 01 NYPO 101", "10 01 BHGN 101", "10 01 786C 101", "10 01 34NH 101", "10 01 567C 101", "10 01 BGHF 101", "10 01 UIDT 101", "         3HJYT 001", "10 01 HYUI 001", "10 01 CICI 001", "10 01 LOIK 001"]

    y: 0
    spacing: 0

    Repeater {
        model: root.slideUpText.length * 2

        Rajdhani {
            size: 8
            Layout.alignment: Qt.AlignLeft
            fontWeight: "bold"
            color: Colors.yellow_goldx30
            text: root.slideUpText[index % root.slideUpText.length]
        }

    }

    NumberAnimation on y {
        from: 0
        to: -300
        duration: 12000
        loops: Animation.Infinite
    }

}
