import QtQuick 2.15

Item {
    anchors.fill: parent

    Canvas {
        id: glitchCanvas

        property var lines: ["USER@TERMINAL:~$ sudo pacman -Syu", "Fetching packages...", ":: Synchronizing package databases", "warning: database is up to date", "Downloading (1/3) core.db", "error: failed to commit transaction", "Press [Y/n] to continue"]

        anchors.fill: parent
        renderStrategy: Canvas.Threaded
        onPaint: {
            var ctx = getContext("2d");
            // background fade
            ctx.fillStyle = "rgba(0,0,0,0.9)";
            ctx.fillRect(0, 0, width, height);
            ctx.font = "18px monospace";
            ctx.fillStyle = "#ff0055";
            // draw random code lines
            for (var i = 0; i < lines.length; i++) {
                var x = Math.random() * width;
                var y = i * 30 + Math.random() * 10;
                ctx.fillText(lines[i], x, y);
            }
            // random glitch bars
            for (var y2 = 0; y2 < height; y2 += 50) {
                if (Math.random() < 0.15) {
                    ctx.fillStyle = "rgba(255,0,85,0.2)";
                    ctx.fillRect(0, y2 + Math.random() * 10, width, 8);
                }
            }
            // noise overlay
            var noise = ctx.getImageData(0, 0, width, height).data;
            for (var p = 0; p < noise.length; p += 4) {
                if (Math.random() < 0.02)
                    noise[p] = noise[p + 1] = noise[p + 2] = Math.random() * 255;

            }
            ctx.putImageData(ctx.getImageData(0, 0, width, height), 0, 0);
        }
    }

    Timer {
        interval: 50
        running: false
        repeat: false
        onTriggered: glitchCanvas.requestPaint()
    }

}
