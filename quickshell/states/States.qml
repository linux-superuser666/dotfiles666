import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
pragma Singleton

QtObject {
    id: states

    property bool levelPanelActive: false
    property bool systemPanelActive: false
    property bool panelNotifyActive: false
    property bool launcherActive: false
    property bool networkActive: false
    property bool quickHackActive: false
    property bool radioStationActive: false
    property bool superUserActive: false
    property bool winSwitchActive: false
    property bool netPopupVisible: false
    property bool wLogOutActive: false
    property bool screenRecordActive: false
    property bool toDoPanelActive: false
    property bool notificationActive: false
    property bool screenShotActive: false

    function toggleScreenShot() {
        States.screenShotActive = !States.screenShotActive;
    }

    function closeScreenShot() {
        screenShotActive = false;
    }

    function toggleToDoPanel() {
        States.toDoPanelActive = !States.toDoPanelActive;
    }

    function closeToDoPanel() {
        toDoPanelActive = false;
    }

    function toggleScreenRecord() {
        States.screenRecordActive = !States.screenRecordActive;
    }

    function closeScreenRecord() {
        screenRecordActive = false;
    }

    function toggleWLogOut() {
        States.wLogOutActive = !States.wLogOutActive;
    }

    function closeWLogOut() {
        wLogOutActive = false;
    }

    function showNetPopup() {
        netPopupVisible = true;
    }

    function hideNetPopup() {
        netPopupVisible = false;
    }

    function toggleNetPopUp() {
        netPopupVisible = !netPopupVisible;
    }

    function toggleWinSwitch() {
        States.winSwitchActive = !States.winSwitchActive;
    }

    function closeWinSwitch() {
        winSwitchActive = false;
    }

    function toggleSuperUser() {
        States.superUserActive = !States.superUserActive;
    }

    function closeSuperUser() {
        superUserActive = false;
    }

    function toggleRadioStation() {
        States.radioStationActive = !States.radioStationActive;
    }

    function closeRadioStation() {
        radioStationActive = false;
    }

    function toggleQuickHack() {
        States.quickHackActive = !States.quickHackActive;
    }

    function closeQuickHack() {
        quickHackActive = false;
    }

    function toggleLauncher() {
        States.launcherActive = !States.launcherActive;
    }

    function closeLauncher() {
        launcherActive = false;
    }

    function toggleNetwork() {
        networkActive = !networkActive;
    }

    function closeNetwork() {
        networkActive = false;
    }

    function toggleSystem() {
        systemPanelActive = !systemPanelActive;
    }

    function closeSystem() {
        systemPanelActive = false;
    }

    function toggleLevel() {
        levelPanelActive = !levelPanelActive;
    }

    function closeLevel() {
        levelPanelActive = false;
    }

    function showNotification() {
        notificationActive = true;
    }

    function hideNotification() {
        notificationActive = false;
    }

}
