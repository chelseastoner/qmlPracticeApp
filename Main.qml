import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic


ApplicationWindow {
    id: window
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")

    Rectangle {
        width: 180; height: 200
        color: "red"
        radius: 5

        Component {
            id: contactDelegate
            Item {
                id: myItem
                required property string name
                required property string number
                width: 180; height: 40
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
    }
}
