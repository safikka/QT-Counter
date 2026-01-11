import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Window

ApplicationWindow {
    id: root
    visible: true
    width: 600
    height: 800
    minimumWidth: 500
    minimumHeight: 500
    title: "Counter App - Learn"
    color: "#f0f2f5"

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 15

        /* Header UI */
        Rectangle {
            Layout.fillWidth: true
            implicitHeight: 100
            color: "white"
            radius: 12
            border.color: "#dce0e4"

            Column {
                anchors.centerIn: parent
                spacing: 5
                Text {
                    text: "Counter App"
                    font.bold: true
                    font.pixelSize: 22
                    anchors.horizontalCenter: parent
                    renderType: Text.NativeRendering
                }
                Text {
                    text: "Status: " + (counterBackend.count > 0 ? "Active" : "Ready")
                    color: "gray"
                    font.pixelSize: 14
                    anchors.horizontalCenter: parent
                    renderType: Text.NativeRendering
                }
            }
        }

        /* Content UI */
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            color: "white"
            radius: 12
            border.color: "#dce0e4"

            Column {
                anchors.centerIn: parent
                spacing: 10
                Text {
                    text: counterBackend.count
                    font.bold: true
                    font.pixelSize: 80
                    color: "#007bff"
                    anchors.horizontalCenter: parent
                    renderType: Text.NativeRendering
                }
                Text {
                    text: "Counted"
                    color: "#8a8d91"
                    font.pixelSize: 16
                    anchors.horizontalCenter: parent
                    renderType: Text.NativeRendering
                }
            }
        }

        /* Buttons */
        RowLayout {
            Layout.fillWidth: true
            Layout.preferredHeight: 50
            spacing: 10

            /* Reset Button */
            Button {
                id: resetBtn
                text: "Reset"
                Layout.fillWidth: true
                Layout.preferredHeight: 45
                onClicked: counterBackend.reset()

                background: Rectangle {
                    color: resetBtn.down ? "#eee" : "white"
                    border.color: "#ccc"
                    radius: 8
                }
                contentItem: Text {
                    text: resetBtn.text
                    font.bold: true
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }
            }

            /* Increment Button */
            Button {
                id: processBtn
                text: "Increment"
                Layout.fillWidth: true
                Layout.preferredHeight: 45
                onClicked: counterBackend.increment()

                background: Rectangle {
                    color: processBtn.down ? "#0056b3" : "#007bff"
                    radius: 8
                }
                contentItem: Text {
                    text: processBtn.text
                    color: "white"
                    font.bold: true
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }
            }
        }
    }
}