import QtMultimedia
import QtQuick

Item {
    id: root

    property bool playWallVideo: true

    anchors.fill: parent
    onPlayWallVideoChanged: {
        if (playWallVideo)
            player.play();
        else
            player.stop();
    }
    // 🔥 trigger saat pertama load
    Component.onCompleted: {
        if (playWallVideo)
            player.play();

    }

    MediaPlayer {
        id: player

        source: "../../assets/wallpaper/wv-luffy.mp4"
        loops: MediaPlayer.Infinite
        autoPlay: root.playWallVideo
        videoOutput: videoOutput
    }

    VideoOutput {
        id: videoOutput

        anchors.fill: parent
    }

}
