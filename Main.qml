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

            component DialogTextInput : Item {
                id: root
                property alias propertyText: nameLabel.text
                property alias inputText: nameInput.text
                height: 40

                Label {
                    id: nameLabel

                    height: 30
                    anchors.left: parent.left
                    anchors.leftMargin: 15
                    anchors.verticalCenter: parent.verticalCenter
                }

                Rectangle {
                    height: 30
                    width: root.width / 2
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
            }

            DialogTextInput {
                id: nameField
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.top: parent.top
                anchors.topMargin: 20
                propertyText: "Name:"
            }

            DialogTextInput {
                id: numberField
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.top: nameField.bottom
                anchors.topMargin: 12
                propertyText: "Number:"
            }

            onAccepted: {
                if (nameField.inputText.length > 0 && numberField.inputText.length > 0) {
                    contactModel.addContact(nameField.inputText, numberField.inputText)
                    nameField.inputText = ""
                    numberField.inputText = ""
                }
            }

            onRejected: {
                nameField.inputText = ""
                numberField.inputText = ""
            }
        }
    }
}
