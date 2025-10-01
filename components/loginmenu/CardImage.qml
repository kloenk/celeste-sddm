import QtQuick

Item {
    id: root

    property alias icon: user_icon.icon
    property alias username: username_text.text
    property string realName: ""//: realname_text.text
    readonly property url atlasFileSelect: "../../assets/FileSelect0.data.png"

    width: card_image.width
    height: card_image.height

    Image {
        id: card_image
        source: root.atlasFileSelect

        anchors {
            leftMargin: -20
            topMargin: -10
        }

        sourceSize.width: 4096
        sourceSize.height: 2048
        sourceClipRect: Qt.rect(745, 508, 780, 275)
    }

    UserIcon {
        id: user_icon
        visible: root.hasUser()

        anchors {
            top: card_image.top
            left: card_image.left
            leftMargin: card_image.width * 0.035
        }
    }

    Text {
        id: realname_text
        text: root.realName != "" ? root.realName : root.username
        visible: root.hasUser()
        color: "#5c3e52"
        font {
            pointSize: 34
            family: "Renogare"
        }
        anchors {
            centerIn: root
            verticalCenterOffset: root.height * -0.25
            horizontalCenterOffset: root.width * 0.15
        }
        width: root.width
        fontSizeMode: Text.HorizontalFit

        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }

    Text {
        id: username_text
        text: ""
        visible: root.hasUser() && root.realName != ""
        color: "#5c3e52"
        font {
            pointSize: 22
            family: "Renogare"
        }
        anchors {
            centerIn: root
            verticalCenterOffset: root.height * -0.05
            horizontalCenterOffset: root.width * 0.15
        }
        width: root.width
        fontSizeMode: Text.HorizontalFit

        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }

    NumberAnimation on x {
        id: animation_select
        running: false

        duration: 200
        from: 0
        to: card_image.width * -0.48
        easing.type: Easing.InQuad
    }
    NumberAnimation on x {
        id: animation_deselect
        running: false

        duration: 200
        from: card_image.width * -0.48
        to: 0
        easing.type: Easing.OutQuad
    }

    function hasUser() {
        return username != "";
    }

    function select() {
        animation_select.start();
    }

    function deselect() {
        animation_deselect.start();
    }
}
