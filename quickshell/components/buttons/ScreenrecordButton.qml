import QtQuick
import qs.services
import qs.states

QtObject {
    required property string mode // full / area
    required property int delay
    required property string text

    function exec() {
        ScreenrecordState.closeScreenrecord();
        Qt.callLater(() => {
            Screenrecorder.toggle(mode, delay);
        });
    }

}
