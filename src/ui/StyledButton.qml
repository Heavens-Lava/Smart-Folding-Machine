import QtQuick 2.15
import QtQuick.Controls 2.15

Rectangle {
    id: root
    property alias text: label.text
    property string icon: ""
    signal clicked()
    width: 240
    height: 80
    radius: Theme.radiusMedium

    property bool isPrimary: true
    property bool isHovered: mouseArea.containsMouse
    property bool isPressed: mouseArea.pressed

    // Dynamic colors based on state
    color: {
        if (isPressed) return isPrimary ? Theme.accentDark : Theme.panelHover
        if (isHovered) return isPrimary ? Theme.accentHover : Theme.panelLight
        return isPrimary ? Theme.accent : Theme.panel
    }

    border.color: isPrimary ? Qt.rgba(0, 0, 0, 0) : Theme.border
    border.width: isPrimary ? 0 : 2

    // Smooth animations
    Behavior on color {
        ColorAnimation { duration: 150; easing.type: Easing.OutCubic }
    }

    // CSS-style shadow effect using layered rectangles
    Rectangle {
        anchors.fill: parent
        anchors.topMargin: isPressed ? 2 : 4
        radius: parent.radius
        color: Qt.rgba(0, 0, 0, 0.2)
        z: -1
        opacity: 0.5

        Behavior on anchors.topMargin {
            NumberAnimation { duration: 150 }
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        onClicked: root.clicked()
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
    }

    // Scale animation
    scale: isPressed ? 0.98 : 1.0
    Behavior on scale {
        NumberAnimation { duration: 150; easing.type: Easing.OutCubic }
    }

    Row {
        anchors.centerIn: parent
        spacing: 12

        Text {
            id: iconLabel
            text: icon
            visible: icon !== ""
            color: isPrimary ? "#ffffff" : Theme.textPrimary
            font.pixelSize: 24
            anchors.verticalCenter: parent.verticalCenter
        }

        Text {
            id: label
            color: isPrimary ? "#ffffff" : Theme.textPrimary
            font.pixelSize: 18
            font.bold: true
            font.family: "Inter, system-ui, sans-serif"
            anchors.verticalCenter: parent.verticalCenter
        }
    }

    // Subtle gradient overlay
    Rectangle {
        anchors.fill: parent
        radius: parent.radius
        gradient: Gradient {
            GradientStop { position: 0.0; color: Qt.rgba(255, 255, 255, isPrimary ? 0.15 : 0.05) }
            GradientStop { position: 1.0; color: Qt.rgba(0, 0, 0, 0) }
        }
        visible: isHovered
        opacity: isHovered ? 1 : 0
        Behavior on opacity {
            NumberAnimation { duration: 150 }
        }
    }
}
