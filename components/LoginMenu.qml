import QtQuick
import "loginmenu"

Column {
    id: root
    property int pageOffset: 0

    signal exit

    visible: false

    move: Transition {
        NumberAnimation {
            properties: "y"
            duration: 200
        }
    }

    spacing: root.height * 0.06
    Card {
        id: card_0

        username: getUserData(0, 1)
        realname: getUserData(0, 2)
        icon: getUserData(0, 4)

        onDown: card_1.hover()
        onUp: prevPage()
        onExit: exitHelper()
        onSelect: {
            card_1.visible = false;
            card_2.visible = false;
        }
        onDeselect: {
            card_1.visible = true;
            card_2.visible = true;
        }
    }

    Card {
        id: card_1

        username: getUserData(1, 1)
        realname: getUserData(1, 2)
        icon: getUserData(1, 4)

        onUp: card_0.hover()
        onDown: card_2.hover()
        onExit: exitHelper()
        onSelect: {
            card_0.visible = false;
            card_2.visible = false;
        }
        onDeselect: {
            card_0.visible = true;
            card_2.visible = true;
        }
    }

    Card {
        id: card_2

        username: getUserData(2, 1)
        realname: getUserData(2, 2)
        icon: getUserData(2, 4)

        onUp: card_1.hover()
        onDown: nextPage()
        onExit: exitHelper()
        onSelect: {
            card_0.visible = false;
            card_1.visible = false;
        }
        onDeselect: {
            card_0.visible = true;
            card_1.visible = true;
        }
    }

    function enter() {
        root.pageOffset = userModel.lastIndex / 3;
        switch (userModel.lastIndex % 3) {
        case 0:
            card_0.hover();
            break;
        case 1:
            card_1.hover();
            break;
        case 2:
            card_2.hover();
            break;
        }
        root.visible = true;
    }

    function exitHelper() {
        root.visible = false;
        root.exit();
    }

    function prevPage() {
        if (root.pageOffset > 0) {
            root.pageOffset--;
        } else {
            root.pageOffset = userModel.count / 3;
        }
        card_2.hover();
    }

    function nextPage() {
        if (((root.pageOffset + 1) * 3) > userModel.count) {
            root.pageOffset++;
        } else {
            root.pageOffset = 0;
        }
        card_0.hover();
    }

    function hasUser(user) {
        return user * (root.pageOffset * 3) <= userModel.count;
    }

    function getUserData(user, role) {
        return userModel.data(userModel.index((root.pageOffset * 3) + user, 0), 0x100 + role);
    }
}
