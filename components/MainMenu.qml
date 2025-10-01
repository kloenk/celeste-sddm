import QtQuick 2.9
import "."
import "mainmenu"

Column {
    id: root
    spacing: eHeight * 0.0125

    property Item selitem: login_button
    property bool animating: false

    signal playSound(sound: string)
    signal enterLoginMenu
    signal enterLoginMenuFinished
    signal enterMainMenu

    Component.onCompleted: {
        login_button.focus = true;
    }

    LoginLabel {
        /*transform: Scale {
	    xScale: root.eScale
            yScale: xScale
	}
	anchors {
            top: background_video.top
            left: background_video.left
            leftMargin: eWidth * 0.1
            topMargin: eHeight * 0.15
	    }*/

        id: login_button
        eHeight: eHeight
        eWidth: eWidth

        onUp: root.changeFocus(sleep_button)
        onDown: root.changeFocus(shutdown_button)
        onEnter: root.enterLoginMenu()

        onIconOutFinished: {
            root.playSound("whooshIn");
            root.enterLoginMenuFinished();
        }
        onIconInFinished: {
            root.playSound("whooshOut");
            root.enterMainMenu();
        }

        onIconShakeStarted: {
            vbox_out.start();
        }
    }

    Column {
        id: intro_vbox
        /*transform: Scale {
            xScale: root.eScale
            yScale: xScale
        }
        anchors {
            top: background_video.top
            left: background_video.left
            leftMargin: root.eWidth * 0.095
            topMargin: root.eHeight * 0.46
            }*/
        spacing: eHeight * 0.025

        SequentialAnimation on x {
            id: vbox_in
            running: false
            property real from
            property real to
            PauseAnimation {
                duration: 100
            }
            NumberAnimation {
                duration: 200
                from: -1000
                to: 0
                easing.type: Easing.OutQuad
            }
        }
        NumberAnimation on x {
            id: vbox_out
            running: false
            from: 0
            to: -1000
            duration: 200
            easing.type: Easing.InQuad
        }

        IconLabel {
            id: shutdown_button
            text: "Shutdown"
            onUp: root.changeFocus(login_button)
            onDown: root.changeFocus(reboot_button)
            image: "../assets/shutdown.png"

            onEnter: {
                if (!sddm.canPowerOff) {
                    root.playSound("invalid");
                } else {
                    root.playSound("select");
                    sddm.powerOff();
                }
            }
        }

        IconLabel {
            id: reboot_button
            text: "Reboot"
            onUp: root.changeFocus(shutdown_button)
            onDown: root.changeFocus(sleep_button)
            image: "../assets/reboot.png"

            onEnter: {
                if (!sddm.canReboot) {
                    root.playSound("invalid");
                } else {
                    root.playSound("select");
                    sddm.reboot();
                }
            }
        }

        IconLabel {
            id: sleep_button
            text: "Sleep"
            onUp: root.changeFocus(reboot_button)
            onDown: root.changeFocus(login_button)
            image: "../assets/sleep.png"

            onEnter: {
                if (!sddm.canSuspend) {
                    root.playSound("invalid");
                } else {
                    root.playSound("select");
                    sddm.suspend();
                }
            }
        }
    }

    Timer {
        id: timer
        repeat: true
        interval: 100
        running: true
        onTriggered: {
            root.selitem.selectColor = String(root.selitem.selectColor) == "#ffff8b" ? "#9aff84" : "#ffff8b";
        }
    }

    function changeFocus(item) {
        root.playSound("move");
        selitem.deselectAnimation();
        item.selectAnimation();
        item.focus = true;
        selitem = item;
    }

    function startOutAnimation() {
        login_button.startOutAnimation();
    }

    function startInAnimation() {
        vbox_in.start();
        login_button.startInAnimation();
        login_button.focus = true;
    }
}
