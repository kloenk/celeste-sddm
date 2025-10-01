import QtQuick

Text {
    id: root

    property alias running: timer_color.running

    color: "white"
    font {
        family: "Renogare"
    }
    style: Text.Outline
    styleColor: "black"

    Timer {
        id: timer_color
        repeat: true
        interval: 100
        running: false
        onTriggered: {
            root.color = String(root.color) == "#ffff8b" ? "#9aff84" : "#ffff8b";
        }
    }

    ShakeAnimation on y {
        id: y_bob
        value: 0
        shake: 50
        length: 200
    }

    function select() {
        y_bob.start();
        timer_color.start();
    }

    function deselect() {
        timer_color.stop();
        root.color = "white";
    }
}
