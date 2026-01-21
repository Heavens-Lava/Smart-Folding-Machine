import QtQuick 2.15
import QtQuick.Controls 2.15

ApplicationWindow {
    id: root
    width: 800
    height: 480
    visible: true
    title: "Folding Machine"

    StackView {
        id: stack
        anchors.fill: parent
        initialItem: homePage
    }

    // when backend enters a run mode, push the run screen
    property bool runPushed: false

    Connections {
        target: backend
        function onModeChanged() {
            if (backend.mode !== "idle" && !root.runPushed) {
                stack.push(runScreen)
                root.runPushed = true
            } else if (backend.mode === "idle" && root.runPushed) {
                // pop back to home (ensure stack has at least one)
                if (stack.depth > 1) {
                    stack.pop()
                }
                root.runPushed = false
            }
        }
    }

    Component {
        id: homePage
        Item {
            anchors.fill: parent

            // Modern gradient background
            Rectangle {
                anchors.fill: parent
                gradient: Gradient {
                    GradientStop { position: 0.0; color: Theme.backgroundGradientStart }
                    GradientStop { position: 1.0; color: Theme.backgroundGradientEnd }
                }
            }

            // Main content
            Column {
                anchors.centerIn: parent
                spacing: Theme.spacingXLarge
                width: parent.width * 0.85

                // Hero section
                Column {
                    anchors.horizontalCenter: parent.horizontalCenter
                    spacing: Theme.spacing

                    Text {
                        text: "Folding Machine"
                        font.pixelSize: Theme.fontSizeHero
                        font.bold: true
                        color: Theme.textPrimary
                        horizontalAlignment: Text.AlignHCenter
                        anchors.horizontalCenter: parent.horizontalCenter
                        font.family: "Inter, system-ui, sans-serif"

                        // Subtle text shadow
                        style: Text.Raised
                        styleColor: Qt.rgba(0, 0, 0, 0.5)
                    }

                    Text {
                        text: "Professional Garment Folding System"
                        font.pixelSize: Theme.fontSizeBody
                        color: Theme.textSecondary
                        horizontalAlignment: Text.AlignHCenter
                        anchors.horizontalCenter: parent.horizontalCenter
                        font.family: "Inter, system-ui, sans-serif"
                    }
                }

                // Primary action buttons
                Row {
                    spacing: Theme.spacingLarge
                    anchors.horizontalCenter: parent.horizontalCenter

                    StyledButton {
                        text: "Start Mode"
                        icon: "▶"
                        width: 260
                        height: 90
                        isPrimary: true
                        onClicked: stack.push(modeSelection)
                    }

                    StyledButton {
                        text: "Maintenance"
                        icon: "🔧"
                        width: 260
                        height: 90
                        isPrimary: false
                    }
                }

                // Status cards
                Row {
                    spacing: Theme.spacingLarge
                    anchors.horizontalCenter: parent.horizontalCenter

                    // Camera status card
                    Rectangle {
                        width: 260
                        height: 80
                        radius: Theme.radiusMedium
                        color: Theme.panel
                        border.color: backend.cameraConnected ? Theme.success : Theme.warn
                        border.width: 2

                        Row {
                            anchors.centerIn: parent
                            spacing: 12

                            Text {
                                text: "📷"
                                font.pixelSize: 28
                            }

                            Column {
                                spacing: 4
                                anchors.verticalCenter: parent.verticalCenter

                                Text {
                                    text: "Camera Status"
                                    font.pixelSize: Theme.fontSizeSmall
                                    color: Theme.textSecondary
                                    font.family: "Inter, system-ui, sans-serif"
                                }

                                Text {
                                    text: backend.cameraConnected ? "Connected" : "Not found"
                                    font.pixelSize: Theme.fontSizeBody
                                    font.bold: true
                                    color: backend.cameraConnected ? Theme.successLight : Theme.warn
                                    font.family: "Inter, system-ui, sans-serif"
                                }
                            }
                        }
                    }

                    // Mode status card
                    Rectangle {
                        width: 260
                        height: 80
                        radius: Theme.radiusMedium
                        color: Theme.panel
                        border.color: Theme.border
                        border.width: 2

                        Row {
                            anchors.centerIn: parent
                            spacing: 12

                            Rectangle {
                                width: 12
                                height: 12
                                radius: 6
                                color: backend.mode !== "idle" ? Theme.success : Theme.textMuted
                                anchors.verticalCenter: parent.verticalCenter
                            }

                            Column {
                                spacing: 4
                                anchors.verticalCenter: parent.verticalCenter

                                Text {
                                    text: "Current Mode"
                                    font.pixelSize: Theme.fontSizeSmall
                                    color: Theme.textSecondary
                                    font.family: "Inter, system-ui, sans-serif"
                                }

                                Text {
                                    text: backend.mode.charAt(0).toUpperCase() + backend.mode.slice(1)
                                    font.pixelSize: Theme.fontSizeBody
                                    font.bold: true
                                    color: Theme.textPrimary
                                    font.family: "Inter, system-ui, sans-serif"
                                }
                            }
                        }
                    }
                }

                // Secondary navigation
                Row {
                    spacing: Theme.spacing
                    anchors.horizontalCenter: parent.horizontalCenter

                    StyledButton {
                        text: "Presets"
                        icon: "⚡"
                        width: 180
                        height: 60
                        isPrimary: false
                        onClicked: stack.push(presetsPage)
                    }

                    StyledButton {
                        text: "Settings"
                        icon: "⚙"
                        width: 180
                        height: 60
                        isPrimary: false
                        onClicked: stack.push(settingsPage)
                    }
                }
            }
        }
    }

    Component {
        id: modeSelection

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
                width: parent.width * 0.85

                // Header
                Column {
                    anchors.horizontalCenter: parent.horizontalCenter
                    spacing: 8

                    Text {
                        text: "Select Folding Mode"
                        font.pixelSize: Theme.fontSizeH1
                        font.bold: true
                        color: Theme.textPrimary
                        horizontalAlignment: Text.AlignHCenter
                        anchors.horizontalCenter: parent.horizontalCenter
                        font.family: "Inter, system-ui, sans-serif"
                    }

                    Text {
                        text: "Choose the operation mode for your folding task"
                        font.pixelSize: Theme.fontSizeBody
                        color: Theme.textSecondary
                        horizontalAlignment: Text.AlignHCenter
                        anchors.horizontalCenter: parent.horizontalCenter
                        font.family: "Inter, system-ui, sans-serif"
                    }
                }

                // Mode selection grid
                Grid {
                    columns: 2
                    columnSpacing: Theme.spacingLarge
                    rowSpacing: Theme.spacingLarge
                    anchors.horizontalCenter: parent.horizontalCenter

                    StyledButton {
                        text: "Single Fold"
                        icon: "📄"
                        width: 260
                        height: 120
                        isPrimary: true
                        onClicked: {
                            backend.startMode("single")
                            stack.pop()
                        }
                    }

                    StyledButton {
                        text: "Batch (10)"
                        icon: "📚"
                        width: 260
                        height: 120
                        isPrimary: true
                        onClicked: {
                            backend.startMode("batch10")
                            stack.pop()
                        }
                    }

                    StyledButton {
                        text: "Custom"
                        icon: "⚡"
                        width: 260
                        height: 120
                        isPrimary: true
                    }

                    StyledButton {
                        text: "Back"
                        icon: "←"
                        width: 260
                        height: 120
                        isPrimary: false
                        onClicked: stack.pop()
                    }
                }
            }
        }
    }

    Component {
        id: runScreen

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
                anchors.fill: parent
                anchors.margins: Theme.spacingLarge
                spacing: Theme.spacingLarge

                // Header with status
                Rectangle {
                    width: parent.width
                    height: 80
                    radius: Theme.radiusLarge
                    color: Theme.panel
                    border.color: Theme.border
                    border.width: 2

                    Row {
                        anchors.centerIn: parent
                        spacing: Theme.spacing

                        Rectangle {
                            width: 16
                            height: 16
                            radius: 8
                            color: backend.mode !== "idle" ? Theme.success : Theme.textMuted
                            anchors.verticalCenter: parent.verticalCenter

                            // Pulsing animation when active
                            SequentialAnimation on opacity {
                                running: backend.mode !== "idle"
                                loops: Animation.Infinite
                                NumberAnimation { to: 0.3; duration: 800 }
                                NumberAnimation { to: 1.0; duration: 800 }
                            }
                        }

                        Column {
                            spacing: 4
                            anchors.verticalCenter: parent.verticalCenter

                            Text {
                                text: "Active Mode"
                                font.pixelSize: Theme.fontSizeSmall
                                color: Theme.textSecondary
                                font.family: "Inter, system-ui, sans-serif"
                            }

                            Text {
                                text: backend.mode.charAt(0).toUpperCase() + backend.mode.slice(1)
                                font.pixelSize: Theme.fontSizeH3
                                font.bold: true
                                color: Theme.textPrimary
                                font.family: "Inter, system-ui, sans-serif"
                            }
                        }
                    }
                }

                // Main content area
                Row {
                    spacing: Theme.spacingLarge
                    anchors.horizontalCenter: parent.horizontalCenter

                    // Camera preview
                    Rectangle {
                        id: camPreview
                        width: 500
                        height: 320
                        color: "#0a0f1a"
                        radius: Theme.radiusLarge
                        border.color: backend.cameraConnected ? Theme.success : Theme.border
                        border.width: 3

                        Column {
                            anchors.centerIn: parent
                            spacing: Theme.spacing

                            Text {
                                text: "📹"
                                font.pixelSize: 48
                                anchors.horizontalCenter: parent.horizontalCenter
                                opacity: 0.6
                            }

                            Text {
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: backend.cameraConnected ? "Camera Feed Active" : "Camera Not Available"
                                color: backend.cameraConnected ? Theme.successLight : Theme.textMuted
                                font.pixelSize: Theme.fontSizeBody
                                font.family: "Inter, system-ui, sans-serif"
                            }
                        }

                        // Decorative corners
                        Rectangle {
                            width: 20
                            height: 3
                            color: Theme.accent
                            anchors.top: parent.top
                            anchors.left: parent.left
                            anchors.margins: 8
                        }
                        Rectangle {
                            width: 3
                            height: 20
                            color: Theme.accent
                            anchors.top: parent.top
                            anchors.left: parent.left
                            anchors.margins: 8
                        }
                    }

                    // Control panel
                    Rectangle {
                        width: 260
                        height: 320
                        radius: Theme.radiusLarge
                        color: Theme.panel
                        border.color: Theme.border
                        border.width: 2

                        Column {
                            anchors.centerIn: parent
                            spacing: Theme.spacingLarge
                            width: parent.width - 40

                            // Progress section
                            Column {
                                spacing: Theme.spacing
                                width: parent.width

                                Text {
                                    text: "Progress"
                                    font.pixelSize: Theme.fontSizeSmall
                                    color: Theme.textSecondary
                                    font.family: "Inter, system-ui, sans-serif"
                                }

                                Text {
                                    text: backend.progress + "%"
                                    font.pixelSize: Theme.fontSizeH1
                                    font.bold: true
                                    color: Theme.textPrimary
                                    font.family: "Inter, system-ui, sans-serif"
                                }

                                Rectangle {
                                    width: parent.width
                                    height: 12
                                    radius: 6
                                    color: Theme.panelLight
                                    border.color: Theme.border
                                    border.width: 1

                                    Rectangle {
                                        width: parent.width * (backend.progress / 100.0)
                                        height: parent.height
                                        radius: parent.radius
                                        color: Theme.accent

                                        Behavior on width {
                                            NumberAnimation { duration: 300; easing.type: Easing.OutCubic }
                                        }

                                        gradient: Gradient {
                                            GradientStop { position: 0.0; color: Theme.accentHover }
                                            GradientStop { position: 1.0; color: Theme.accent }
                                        }
                                    }
                                }
                            }

                            // Emergency stop button
                            StyledButton {
                                text: "Emergency Stop"
                                icon: "⏹"
                                width: parent.width
                                height: 70
                                isPrimary: false
                                onClicked: backend.stop()

                                // Override color for danger
                                color: {
                                    if (isPressed) return Qt.darker(Theme.danger, 1.2)
                                    if (isHovered) return Qt.lighter(Theme.danger, 1.2)
                                    return Theme.danger
                                }
                                border.width: 0
                            }
                        }
                    }
                }

                // Bottom navigation
                Row {
                    anchors.horizontalCenter: parent.horizontalCenter
                    spacing: Theme.spacing

                    StyledButton {
                        text: "Back to Home"
                        icon: "🏠"
                        width: 240
                        height: 60
                        isPrimary: false
                        onClicked: {
                            backend.stop()
                            stack.pop()
                            root.runPushed = false
                        }
                    }
                }
            }
        }
    }

    Rectangle {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        height: 60
        color: Theme.panel
        border.color: Theme.border
        border.width: 2

        Row {
            anchors.centerIn: parent
            spacing: Theme.spacingLarge

            Text {
                text: "Overall Progress"
                color: Theme.textSecondary
                font.pixelSize: Theme.fontSizeSmall
                font.family: "Inter, system-ui, sans-serif"
                anchors.verticalCenter: parent.verticalCenter
            }

            Rectangle {
                width: 350
                height: 14
                radius: 7
                color: Theme.panelLight
                border.color: Theme.borderLight
                border.width: 1
                anchors.verticalCenter: parent.verticalCenter

                Rectangle {
                    width: parent.width * (backend.progress / 100.0)
                    height: parent.height
                    radius: parent.radius
                    color: Theme.accent

                    Behavior on width {
                        NumberAnimation { duration: 300; easing.type: Easing.OutCubic }
                    }

                    gradient: Gradient {
                        GradientStop { position: 0.0; color: Theme.accentHover }
                        GradientStop { position: 1.0; color: Theme.accent }
                    }
                }
            }

            Text {
                text: backend.progress + "%"
                color: Theme.textPrimary
                font.pixelSize: Theme.fontSizeBody
                font.bold: true
                font.family: "Inter, system-ui, sans-serif"
                anchors.verticalCenter: parent.verticalCenter
            }
        }
    }

    Component { id: settingsPage; Item { anchors.fill: parent; Settings { anchors.fill: parent } } }
    Component { id: presetsPage; Item { anchors.fill: parent; Rectangle { anchors.fill: parent; color: Theme.panel; Text { text: "Presets"; anchors.centerIn: parent; color: "#e6eef8" } } } }

}
