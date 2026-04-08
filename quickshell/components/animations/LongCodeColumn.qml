import QtQuick
import QtQuick.Layouts
import qs.components.styles
import qs.components.texts

ColumnLayout {
    id: root

    property bool stateActive: false
    property var texts: ["#include <iostream>", "#include <vector>", "using namespace std;", "int main() {", "    vector<int> numbers;", "    numbers.push_back(10);", "    numbers.push_back(20);", "    numbers.push_back(30);", "    int sum = 0;", "    for(int i = 0; i < numbers.size(); i++) {", "        cout << numbers[i] << endl;}", "    for(int n : numbers) {sum += n;}", "    if(sum > 0) {", "        cout << \"Total: \" << sum << endl;}", "    int maxValue = numbers[0];", "    for(int n : numbers) {", "        if(n > maxValue) maxValue = n;}", "    cout << \"Max: \" << maxValue << endl;", "    bool running = true;", "    while(running) {running = false;}", "    return 0;", "}"]
    property int highlightIndex: -1

    width: 150
    spacing: 2

    Repeater {
        model: root.texts.length

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 14
            color: index === root.highlightIndex ? Colors.yellow_goldx70 : "transparent"

            Rajdhani {
                anchors.verticalCenter: parent.verticalCenter
                fontWeight: "bold"
                color: index === root.highlightIndex ? Colors.blackx : Colors.redx
                size: 8
                text: root.texts[index]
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
            root.highlightIndex++;
            if (root.highlightIndex >= root.texts.length)
                root.highlightIndex = 0;

        }
    }

}
