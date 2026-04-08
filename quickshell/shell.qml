//@ pragma Env QSG_RENDER_LOOP=threaded
//@ pragma Env QSG_RHI_BACKEND=opengl
//@ pragma Env QT_QPA_PLATFORM=wayland
//@ pragma Env QT_QUICK_FLICKABLE_WHEEL_DECELERATION=10000
//@ pragma Env QSG_RHI_BACKEND=opengl
//@ pragma Env QT_QPA_PLATFORM=wayland
//pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Services.Mpris
import Quickshell.Services.Notifications
import Quickshell.Services.Pipewire
import Quickshell.Wayland
import qs.huds
import qs.overlays
import qs.panels

ShellRoot {
    Variants {
        model: Quickshell.screens

        delegate: Scope {
            required property var modelData

            SystemMonitor {
                screen: modelData
            }

            Network {
                screen: modelData
            }

            Options {
                screen: modelData
            }

            HyprNodes {
                screen: modelData
            }

            Chrono {
                screen: modelData
            }

            CalendarPopUp {
                screen: modelData
            }

            AccessNodes {
                screen: modelData
            }

            Wallpaper {
                screen: modelData
            }

            Lockscreen {
                screen: modelData
            }

            PixelPick {
                screen: modelData
            }

            DiskPopUp {
                screen: modelData
            }

            RadioPopUp {
                screen: modelData
            }

            RadioStation {
                screen: modelData
            }

            NetPopUp {
                screen: modelData
            }

            BattPopUp {
                screen: modelData
            }

            AppSwitch {
                screen: modelData
            }

            QuickCtrl {
                screen: modelData
            }

            PixelHack {
                screen: modelData
            }

            Launcher {
                screen: modelData
            }

            ToDo {
                screen: modelData
            }

            Quickhack {
                screen: modelData
            }

            NotifyPopUp {
                screen: modelData
            }

            Notification {
                screen: modelData
                notificationServer: notificationServer
            }

            NotificationServer {
                id: notificationServer
            }

            Connections {
                function onReloadCompleted() {
                    Quickshell.inhibitReloadPopup();
                }

                function onReloadFailed() {
                    Quickshell.inhibitReloadPopup();
                }

                target: Quickshell
            }

        }

    }

}
