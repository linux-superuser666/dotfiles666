import Qt5Compat.GraphicalEffects
import QtMultimedia
import QtQuick
import QtQuick.Layouts
import QtQuick.Shapes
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

Rectangle {
    id: root

    property real openHover: 1
    property real borderW: 1
    property color borderC: Colors.redx80
    property color fillGradi: Colors.redx40
    property color bracketC: Colors.redx80
    property string shadowColor: Colors.redx80
    property string text: "0"
    property real fillPercent: 0
    property real totalDisk: 100

    width: 42
    height: 47
    color: "transparent"
    layer.enabled: true
    layer.smooth: true

    Storage {
        id: diskUsed

        onFreeDiskChanged: {
            let freeGB = parseFloat(diskUsed.freeDisk);
            let usedGB = root.totalDisk - freeGB;
            root.fillPercent = Math.min(Math.max(usedGB / root.totalDisk, 0), 1);
            root.text = usedGB.toFixed(0);
        }
    }

    ColumnLayout {
        anchors.bottom: parent.bottom
        spacing: root.openHover

        Rectangle {
            id: bracket

            width: 26
            height: 2
            color: "transparent"
            Layout.alignment: Qt.AlignHCenter

            Shape {
                width: bracket.width
                height: bracket.height

                ShapePath {
                    fillColor: root.bracketC
                    strokeWidth: 0

                    PathLine {
                        x: bracket.width * 0.9
                        y: 0
                    }

                    PathLine {
                        x: bracket.width
                        y: bracket.height
                    }

                    PathLine {
                        x: 0
                        y: bracket.height
                    }

                    PathLine {
                        x: bracket.width * 0.1
                        y: 0
                    }

                }

            }

        }

        Rectangle {
            width: 42
            height: 42
            Layout.alignment: Qt.AlignBottom
            color: "transparent"

            DiskButtonCell {
                bgColor: "transparent"
                borderColor: root.borderC
                borderWidth: root.borderW
                cellWidth: parent.width
                fillGrad: root.fillGradi
                fillPercent: root.fillPercent
                cellHeight: parent.height
            }

            Rectangle {
                width: 38
                height: 41
                Layout.alignment: Qt.AlignBottom
                color: "transparent"

                Canvas {
                    id: particleCanvas

                    property int particleCount: 100
                    property var particles: []

                    anchors.fill: parent
                    onPaint: {
                        var ctx = getContext("2d");
                        ctx.clearRect(0, 0, width, height);
                        ctx.fillStyle = Colors.yellow_goldx10;
                        for (var i = 0; i < particles.length; i++) {
                            var p = particles[i];
                            ctx.beginPath();
                            ctx.arc(p.x, p.y, p.size, 0, 2 * Math.PI);
                            ctx.fill();
                        }
                    }
                    Component.onCompleted: {
                        for (var i = 0; i < particleCount; i++) {
                            particles.push({
                                "x": Math.random() * width,
                                "y": Math.random() * height,
                                "size": Math.random() * 0.2 + 1,
                                "vx": (Math.random() - 0.5) * 1.5,
                                "vy": (Math.random() - 0.5) * 1.5
                            });
                        }
                    }

                    Timer {
                        interval: 48
                        running: true
                        repeat: true
                        onTriggered: {
                            for (var i = 0; i < particleCanvas.particles.length; i++) {
                                var p = particleCanvas.particles[i];
                                p.x += p.vx;
                                p.y += p.vy;
                                if (p.x < 0)
                                    p.x = particleCanvas.width;

                                if (p.x > particleCanvas.width)
                                    p.x = 0;

                                if (p.y < 0)
                                    p.y = particleCanvas.height;

                                if (p.y > particleCanvas.height)
                                    p.y = 0;

                            }
                            particleCanvas.requestPaint();
                        }
                    }

                }

            }

        }

    }

    Rectangle {
        width: parent.width
        height: 35
        anchors.bottom: parent.bottom
        color: "transparent"

        Rectangle {
            width: parent.width
            height: parent.height
            color: "transparent"

            Image {
                anchors.centerIn: parent
                width: 25
                height: 25
                source: "../../assets/icons/disk-icon.png"
                fillMode: Image.PreserveAspectFit
            }

        }

    }

    layer.effect: DropShadow {
        samples: 17
        source: root
        horizontalOffset: 0
        verticalOffset: 0
        radius: 8
        color: root.shadowColor
    }

}
