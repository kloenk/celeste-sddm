import QtQuick

Item {
    id: root

    property bool hasUser: false
    property bool lock: false
    property string password: ""
    property bool loginFailed: false
    readonly property url atlasFileSelect: "../../assets/FileSelect0.data.png"

    width: 780
    height: 275

    Image {
        id: ticket_image
        source: root.atlasFileSelect

        sourceSize.width: 4096
        sourceSize.height: 2048
        sourceClipRect: Qt.rect(1830, 0, 743, 252)

        anchors.centerIn: root
    }

    Rectangle {
        width: root.width
        anchors.verticalCenter: root.verticalCenter

        Rectangle {
            id: cursor
            width: parent.width * 0.02
            height: password_field.height
            color: "#5c3e52"
            anchors.centerIn: parent
            visible: root.hasUser
            Timer {
                id: cursor_timer
                repeat: true
                running: false
                interval: 200
                onTriggered: {
                    if (root.password.length == 0)
                        cursor.visible = !cursor.visible;
                    else
                        cursor.visible = false;
                }
            }
        }

        Text {
            id: password_field
            color: "#5c3e52"
            font {
                pointSize: 22
                family: "Renogare"
            }
            anchors.centerIn: parent
            fontSizeMode: Text.HorizontalFit
            text: ""

            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
        }

	Text {
            id: result_field
            color: "#5c3e52"
            font {
                pointSize: 16
                family: "Renogare"
            }
            anchors {
		horizontalCenter: parent.horizontalCenter
		top: parent.top
		topMargin: root.height * 0.2
	    }
            fontSizeMode: Text.HorizontalFit
            text: "Login Failed"
	    visible: root.loginFailed

            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
        }


        AnimatedImage {
            id: run_animation
            scale: 0.5
            anchors.centerIn: cursor
            source: "../../assets/run.gif"
            visible: root.lock
        }
    }

    NumberAnimation on x {
        id: animation_select
        running: false

        duration: 200
        from: root.width * 0.1
        to: root.width * 0.45
        easing.type: Easing.InQuad
    }
    NumberAnimation on x {
        id: animation_deselect
        running: false

        duration: 200
        from: root.width * 0.45
        to: root.width * 0.1
        easing.type: Easing.OutQuad

        onFinished: {
            cursor_timer.stop();
            password_field.text = "";
            cursor.visible = hasUser;
        }
    }
    NumberAnimation on x {
        id: animation_hover
        running: false

        duration: 100
        from: 0
        to: root.width * 0.1
        easing.type: Easing.InQuad
    }
    NumberAnimation on x {
        id: animation_unhover
        running: false
        duration: 100
        from: root.width * 0.1
        to: 0
        easing.type: Easing.OutQuad
    }

    function deleteChar() {
        if (root.password == "")
            return;
        password = password.substring(0, password.length - 1);
    }

    function addChar(text) {
        root.password += text;
        cursor.visible = false;
    }

    function select() {
        if (hasUser) {
            password_field.text = Qt.binding(function () {
                if (password.length > 15)
                    return "\u25cf".repeat(15) + "...";
                return "\u25cf".repeat(password.length);
            });
            cursor_timer.start();
        } else {
            password_field.text = "No User Available";
        }

        root.lock = false;
        animation_select.start();
    }

    function deselect() {
        animation_deselect.start();
        password = "";
    }

    function hover() {
        animation_hover.start();
    }

    function unhover() {
        animation_unhover.start();
    }

    function loginFailed() {
        root.lock = false;
	root.loginFailed = true;
	password = "";
    }
}
