import QtQuick
import ".."

Column {
    id: login_label

    property color selectColor: "#ffff8b"
    property real eHeight: 0
    property real eWidth: 0

    signal enter
    signal up
    signal down
    signal iconOutFinished
    signal iconInFinished
    signal iconShakeStarted
    signal iconShakeFinished

    function startOutAnimation() {
        icon_shake.start();
    }

    function startInAnimation() {
        icon_in.start();
    }

    function selectAnimation() {
        y_bob.value = anchors.topMargin;
        y_bob.start();
    }
    function deselectAnimation() {
        y_bob.stop();
    }

    ShakeAnimation on anchors.topMargin {
        id: y_bob
        length: 200
        shake: login_label.eHeight * 0.01
    }

    SequentialAnimation on x {
        id: icon_in
        running: false

        onFinished: login_label.iconInFinished()
        PauseAnimation {
            duration: 100
        }
        NumberAnimation {
            duration: 200
            from: -1000
            to: login_label.eWidth * 0.1
            easing.type: Easing.OutQuad
        }
    }
    SequentialAnimation on x {
        id: icon_out
        running: false

        onFinished: {
            login_label.iconOutFinished();
        }

        NumberAnimation {
            duration: 200
            from: login_label.eWidth * 0.1
            to: -1000
            easing.type: Easing.InQuad
        }
        PauseAnimation {
            duration: 100
        }
    }

    Image {
        id: login_icon
        source: "../../assets/mountain.png"
        // create the fucking impossible animation
        SequentialAnimation on rotation {
            id: icon_shake
            running: false
            property int length: 400

            onStarted: {
                icon_bob.start();
                login_label.iconShakeStarted();
            }

            onFinished: {
                icon_out.start();
                login_label.iconShakeFinished();
            }

            RotationAnimation {
                from: 10
                to: -7
                duration: icon_shake.length * 0.4
                easing.type: Easing.InOutQuad
            }
            RotationAnimation {
                from: -7
                to: 4.5
                duration: icon_shake.length * 0.25
                easing.type: Easing.InOutQuad
            }
            RotationAnimation {
                from: 4.5
                to: -2
                duration: icon_shake.length * 0.25
                easing.type: Easing.InOutQuad
            }
            RotationAnimation {
                from: -2
                to: 0
                duration: icon_shake.length * 0.1
                easing.type: Easing.InOutQuad
            }
            PauseAnimation {
                duration: 100
            }
        }

        SequentialAnimation on y {
            id: icon_bob
            running: false
            property int length: 400
            property real value: 0
            property real amp: -40
            NumberAnimation {
                from: icon_bob.value + icon_bob.amp
                to: icon_bob.value
                duration: icon_bob.length * 0.5
                easing.type: Easing.InQuad
            }
            NumberAnimation {
                from: icon_bob.value
                to: icon_bob.amp * 0.4 + icon_bob.value
                duration: icon_bob.length * 0.30
                easing.type: Easing.OutQuad
            }
            NumberAnimation {
                from: icon_bob.value + icon_bob.amp * 0.4
                to: icon_bob.value
                duration: icon_bob.length * 0.20
            }
        }
    }

    Text {
        text: "LOGIN"
        color: parent.focus ? parent.selectColor : "white"
        font {
            pointSize: 48
            family: "Renogare"
        }
        style: Text.Outline
        styleColor: "black"
        anchors.horizontalCenter: login_icon.horizontalCenter
    }

    Keys.onPressed: event => {
        if (event.isAutoRepeat)
            return;
        switch (event.key) {
        case Qt.Key_Return:
        case Qt.Key_Enter:
        case Qt.Key_C:
        case Qt.Key_Right:
        case Qt.Key_D:
        case Qt.Key_L:
            enter();
            break;
        case Qt.Key_Up:
        case Qt.Key_W:
        case Qt.Key_K:
            up();
            break;
        case Qt.Key_Down:
        case Qt.Key_S:
        case Qt.Key_J:
            login_label.down();
            break;
        }
    }

    MouseArea {
        onPressed: login_label.enter()
    }
}
