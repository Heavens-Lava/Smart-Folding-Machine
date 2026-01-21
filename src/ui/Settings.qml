import QtQuick 2.15
import QtQuick.Controls 2.15

Item {
    anchors.fill: parent

    // Gradient background
    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: Theme.backgroundGradientStart }
            GradientStop { position: 1.0; color: Theme.backgroundGradientEnd }
        }
    }

    Column {
        anchors.centerIn: parent
        spacing: Theme.spacingXLarge
        width: parent.width * 0.8

        // Header
        Column {
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 8

            Text {
                text: "Settings"
                font.pixelSize: Theme.fontSizeH1
                font.bold: true
                color: Theme.textPrimary
                anchors.horizontalCenter: parent.horizontalCenter
                font.family: "Inter, system-ui, sans-serif"
            }

            Text {
                text: "Configure your folding machine preferences"
                font.pixelSize: Theme.fontSizeBody
                color: Theme.textSecondary
                anchors.horizontalCenter: parent.horizontalCenter
                font.family: "Inter, system-ui, sans-serif"
            }
        }

        // Settings panel
        Rectangle {
            width: 600
            height: 200
            radius: Theme.radiusLarge
            color: Theme.panel
            border.color: Theme.border
            border.width: 2
            anchors.horizontalCenter: parent.horizontalCenter

            Column {
                anchors.centerIn: parent
                spacing: Theme.spacingLarge
                width: parent.width - 60

                // Kiosk mode setting
                Rectangle {
                    width: parent.width
                    height: 60
                    radius: Theme.radiusMedium
                    color: Theme.panelLight
                    border.color: Theme.borderLight
                    border.width: 1

                    Row {
                        anchors.fill: parent
                        anchors.margins: Theme.spacing
                        spacing: Theme.spacing

                        Column {
                            spacing: 4
                            anchors.verticalCenter: parent.verticalCenter
                            width: parent.width - 80

                            Text {
                                text: "Kiosk Mode"
                                font.pixelSize: Theme.fontSizeBody
                                font.bold: true
                                color: Theme.textPrimary
                                font.family: "Inter, system-ui, sans-serif"
                            }

                            Text {
                                text: "Run application in fullscreen kiosk mode"
                                font.pixelSize: Theme.fontSizeSmall
                                color: Theme.textSecondary
                                font.family: "Inter, system-ui, sans-serif"
                            }
                        }

                        Switch {
                            id: kioskSwitch
                            checked: false
                            anchors.verticalCenter: parent.verticalCenter
                        }
                    }
                }

                // Camera check button
                StyledButton {
                    text: "Check Camera"
                    icon: "📷"
                    width: parent.width
                    height: 70
                    isPrimary: true
                    onClicked: backend.startCamera()
                }
            }
        }

        // Navigation
        Row {
            spacing: Theme.spacing
            anchors.horizontalCenter: parent.horizontalCenter

            StyledButton {
                text: "Back"
                icon: "←"
                width: 200
                height: 60
                isPrimary: false
                onClicked: stack.pop()
            }
        }
    }
}
