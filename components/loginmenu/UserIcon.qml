import QtQuick

Item {
    id: root
    property url icon
    readonly property url atlasFileSelect: "../../assets/FileSelect0.data.png"

    width: 260
    height: 260

    Image {
        source: root.icon

        width: root.width * 0.8
        height: root.height * 0.8
        fillMode: Image.PreserveAspectCrop

        anchors {
            centerIn: overlay
            margins: 10
        }
    }

    Image {
        id: overlay

        source: root.atlasFileSelect
        sourceSize.width: 4096
        sourceSize.height: 2048
        sourceClipRect: Qt.rect(150, 245, 260, 255)

        anchors.centerIn: root
    }
}
