import QtQuick
import QtQuick.Controls

import PashaKit.Controls


ApplicationWindow {
    visible: true
    id: window
    width: 700
    height: 700

    Image{
        anchors.fill: parent
        source: Qt.resolvedUrl("assets/map.png")
    }

    RadialMenu{
        model: [
               {text: "1", icon: Qt.resolvedUrl("assets/1.png")},
               {text: "2", icon: Qt.resolvedUrl("assets/2.png")},
               {text: "3", icon: Qt.resolvedUrl("assets/3.png")},
               {text: "4", icon: Qt.resolvedUrl("assets/4.png")},
               {text: "5", icon: Qt.resolvedUrl("assets/5.png")},
               {text: "6", icon: Qt.resolvedUrl("assets/6.png")}
           ]
        anchors.centerIn: window.contentItem
    }
}
