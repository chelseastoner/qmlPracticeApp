import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic


ApplicationWindow {
    id: window
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")
    color: "blue"

    Rectangle {
        anchors.fill: window.contentItem
        anchors.margins: 20
        color: "white"
        radius: 5

        Component {
            id: contactDelegate
            Item {
                id: myItem
                required property string name
                required property string number
                width: parent.width
                height: 40
                Column {
                    Text { text: '<b>Name:</b> ' + myItem.name }
                    Text { text: '<b>Number:</b> ' + myItem.number }
                }
            }
        }

        ListView {
            anchors.fill: parent
            model: contactModel
            delegate: contactDelegate
            highlight: Rectangle { color: "lightsteelblue"; radius: 5 }
            focus: true
        }

        Button {
            text: "ADD CONTACT"
            //anchors.margins: 50
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 40
            anchors.left: parent.left
            anchors.leftMargin: 20

            onClicked: addContactDialog.open()
        }

        Dialog {
            id: addContactDialog

            height: parent.height - 50
            width: parent.width - 50
            anchors.centerIn: parent
            modal: true

            title: "Add Contact"
            standardButtons: Dialog.Ok | Dialog.Cancel

            // component DialogTextInput : Rectangle {
            //     height: 30
            //     width: parent.width / 2
            //     border.color: "black"
            //     border.width: 1

            //     TextInput {
            //         anchors.verticalCenter: parent.verticalCenter
            //         anchors.left: nameLabel.right
            //         anchors.leftMargin: 5
            //         text: "sanity check"
            //     }
            // }

            Label {
                id: nameLabel

                text: "Name:"
                anchors.left: parent.left
                anchors.leftMargin: 15
            }

            Rectangle {
                height: 30
                width: parent.width / 2
                anchors.left: nameLabel.right
                anchors.leftMargin: 10
                anchors.verticalCenter: nameLabel.verticalCenter

                border.color: "black"
                border.width: 1

                TextInput {
                    id: nameInput

                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left
                    anchors.leftMargin: 5
                    text: "sanity"
                }
            }

            onAccepted: {
                if (nameInput.text.length > 0) {
                    contactModel.addContact(nameInput.text, "555-0000")
                    nameInput.text = ""
                }
            }
            onRejected: nameInput.text = ""
        }
    }
}
