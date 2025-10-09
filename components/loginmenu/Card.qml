import QtQuick
import ".."

Item {
    id: root
    property url icon

    property string username: ""
    property alias realname: card_image.realName
    property alias hasUser: ticket_image.hasUser
    property alias lock: ticket_image.lock
    property bool selected: false
    property int sessionIndex: sessionModel.lastIndex

    signal up
    signal down
    signal select
    signal deselect
    signal exit

    width: card_image.width
    height: card_image.height

    Item {
        width: card_image.width
        height: card_image.height

        anchors {
            top: root.top
            left: root.left
        }

        TicketImage {
            id: ticket_image

            hasUser: root.username != ""
        }

        CardImage {
            id: card_image
            icon: root.icon
            username: root.username
        }
    }

    BlinkText {
        id: text_login
        text: "Login"
        visible: root.selected
        font {
            pointSize: 46
        }

        anchors {
            bottom: root.bottom
            bottomMargin: root.height / 3
            horizontalCenter: root.horizontalCenter
        }

        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }

    BlinkText {
        id: text_session
        visible: root.selected
        font {
            pointSize: 22
        }

        anchors {
            bottom: root.bottom
            bottomMargin: root.height / 4
            horizontalCenter: root.horizontalCenter
        }

        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }

    SFX {
        id: sfx_scroll
        source: "../../assets/sfx/scroll.wav"
    }

    Connections {
        target: sddm
        function onLoginSucceeded() {
            ticket_image.password = "";
            ticket_image.lock = false;
        }
        function onLoginFailed() {
            ticket_image.loginFailed();
        }
    }

    Keys.onPressed: key => {
        key.accepted = true;
        if (root.lock)
            return;
        if (root.selected && key.key == Qt.Key_Backspace)
            ticket_image.deleteChar();
	if (root.selected && (key.modifiers & Qt.ControlModifier) && key.key == Qt.Key_Backspace)
	    ticket_image.password = "";
        if (key.isAutoRepeat)
            return;

        // printable char
        if (selected) {
            if (key.key >= 0x20 && key.key < 0x7c) {
                ticket_image.addChar(key.text);
            }

            switch (key.key) {
            case Qt.Key_Escape:
                root.runDeselect();
                break;
            case Qt.Key_Return:
            case Qt.Key_Enter:
                root.login();
                break;
            case Qt.Key_Up:
            case Qt.Key_Down:
                if (text_login.running) {
                    text_login.deselect();
                    text_session.select();
                } else {
                    text_login.select();
                    text_session.deselect();
                }
                break;
            case Qt.Key_Right:
                if (text_login.running) {
                    root.login();
                } else {
                    root.sessionIndex = (root.sessionIndex + 1) % sessionModel.count;
                }
                break;
            case Qt.Key_Left:
                if (text_login.running) {
                    root.runDeselect();
                } else {
                    root.sessionIndex = (root.sessionIndex - 1) % sessionModel.count;
                }
                break;
            }
        } else {
            switch (key.key) {
            case Qt.Key_Return:
            case Qt.Key_Enter:
            case Qt.Key_C:
            case Qt.Key_Right:
                root.runSelect();
                break;
            case Qt.Key_Escape:
            case Qt.Key_Left:
                root.exit();
                break;
            case Qt.Key_Up:
                root.unhover();
                root.up();
                break;
            case Qt.Key_Down:
                root.unhover();
                root.down();
                break;
            }
        }
    }

    function login() {
        if (hasUser) {
            lock = true;
            sddm.login(root.username, ticket_image.password, root.sessionIndex); // todo sessionIndex
        }
    }

    function hover() {
        sfx_scroll.play();
        ticket_image.hover();
        root.focus = true;
    }

    function unhover() {
        ticket_image.unhover();
        root.focus = false;
    }

    function runSelect() {
        root.selected = true;
        text_login.running = true;
        text_login.focus = true;
        sfx_scroll.play();
        card_image.select();
        ticket_image.select();
        root.select();

        root.height = card_image.height * 2.5;

        text_session.text = Qt.binding(function () {
            return "Session: " + sessionModel.data(sessionModel.index(root.sessionIndex, 0), 0x100 + 4);
        });
    }

    function runDeselect() {
        root.selected = false;
        sfx_scroll.play();
        card_image.deselect();
        ticket_image.deselect();
        root.deselect();

        root.height = card_image.height;
    }
}
