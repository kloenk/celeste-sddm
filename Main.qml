import QtQuick 2.9
import QtMultimedia
import "components"

Item {
    id: root
    width: screenModel.geometry.width
    height: screenModel.geometry.height

    property real ratio: height / width
    property real eWidth: {
        if (height / width > ratio)
            return width;
        return height / ratio;
    }
    property real eHeight: ratio * eWidth
    property real eScale: eWidth / 1920

    Component.onCompleted: {
        background.play();
        wind.play();
        bgm.play();
        main_menu.focus = true;
    }

    FontLoader {
        source: "assets/celeste.otf"
    }
    VideoOutput {
        id: background_video
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter
        height: eHeight
        width: eWidth
    }
    MediaPlayer {
        id: background
        loops: MediaPlayer.Infinite
        source: "assets/background.mp4"
        videoOutput: background_video
    }
    MediaPlayer {
        id: bgm
        source: "assets/bgm.wav"
        loops: MediaPlayer.Infinite
        audioOutput: AudioOutput {}
    }
    MediaPlayer {
        id: wind
        source: "assets/wind.wav"
        loops: MediaPlayer.Infinite
        audioOutput: AudioOutput {}
    }
    MediaPlayer {
        id: secret
        source: "assets/wow_so_secret.wav"
        loops: MediaPlayer.Infinite
        audioOutput: AudioOutput {}
    }

    SFX {
        id: move
        source: "assets/sfx/move.wav"
    }
    SFX {
        id: whooshIn
        source: "assets/sfx/whooshIn.wav"
    }
    SFX {
        id: whooshOut
        source: "assets/sfx/whooshOut.wav"
    }
    SFX {
        id: back
        source: "assets/sfx/back.wav"
    }
    SFX {
        id: invalid
        source: "assets/sfx/invalid.wav"
    }
    SFX {
        id: select
        source: "assets/sfx/select.wav"
    }
    SFX {
        id: login
        source: "assets/sfx/login.wav"
    }
    SFX {
        id: success
        source: "assets/sfx/success.wav"
    }

    MainMenu {
        id: main_menu
        transform: Scale {
            xScale: eScale
            yScale: xScale
        }
        anchors {
            top: background_video.top
            left: background_video.left
            leftMargin: eWidth * 0.1
            topMargin: eHeight * 0.15
        }

        onPlaySound: sound => {
            switch (sound) {
            case "move":
                move.play();
                break;
            case "whooshIn":
                whooshIn.play();
                break;
            case "invalid":
                invalid.stop();
                invalid.play();
                break;
            case "select":
                select.play();
                break;
            }
        }
        onEnterLoginMenu: show_login()
        onEnterLoginMenuFinished: {
            root.animating = false; // TODO: move to login_menu finished animating in
            login_menu.enter();
        }
        onEnterMainMenu: {
            root.animating = false;
        }
    }

    LoginMenu {
        id: login_menu

        anchors.centerIn: background_video

        onExit: {
            root.exit_login();
        }
    }

    property bool animating: false
    function show_login() {
        if (root.animating)
            return;
        animating = true;
        login.stop();
        login.play();
        main_menu.focus = false;
        main_menu.startOutAnimation();
    }

    function exit_login() {
        if (root.animating)
            return;
        animating = true;
        back.play();
        main_menu.startInAnimation();
    }

    // deprecated in newer versions
    Connections {
        target: sddm
        function onLoginSucceeded() {
            success.play();
        //login_menu.exit()
        }
        function onLoginFailed() {
        }
    }

    // to hide the mouse
    /*
    MouseArea {
        anchors.fill: parent
        enabled: false
        cursorShape: Qt.BlankCursor
    }*/
}
