pragma Singleton
pragma ComponentBehavior: Bound
import qs.services
import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Pipewire

QtObject {
    id: config

    property var options: ({
        audio: {
            protection: {
                enable: false,
                maxAllowed: 100,
                maxAllowedIncrease: 2
            }
        }
    })
}
