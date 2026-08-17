import QtQuick
import QtQuick.Effects
import QtQuick.Shapes

Item {    
    id: root
    width: parent.width/2
    height: parent.width/2

    property var model: []
    property real hoveredSector: -1
    property real zeroAngle: 270     // верх
    property real sectorOffset: 45   // поворот сектора
    property real angleOffset: (zeroAngle + sectorOffset) % 360

    HoverHandler {
            id: globalHover

            onPointChanged: {
                console.log(hoveredSector)
                const cx = root.width / 2
                const cy = root.height / 2

                const dx = point.position.x - cx
                const dy = point.position.y - cy

                const r = Math.sqrt(dx * dx + dy * dy)

                if (r < root.width / 3 || r > root.width / 2) {
                    hoveredSector = -1
                    return
                }

                let angle = Math.atan2(dy, dx) * 180 / Math.PI
                angle = (angle + 360) % 360

                const step = 360 / repeater.count

                let relativeAngle =
                    (angle - angleOffset + step / 2 + 360) % 360

                hoveredSector = Math.floor(relativeAngle / step)
            }

            onHoveredChanged: {
                        if (!hovered)
                            hoveredSector = -1
                    }
        }

    Repeater
    {
        id: repeater
        model: root.model

        Rectangle {
            width: root.width / 2
            height: root.height / 2
            x: root.width / 2
            y: root.height / 2 - height

            // color: "grey"
            color: "transparent"
            transform: [
                Rotation{origin.x: 0; origin.y: height; angle: index*(360/repeater.count)}
            ]

            Image {
                id: image
                source: Qt.resolvedUrl("assets/images/sector_" + repeater.count + ".svg")
                fillMode: Image.PreserveAspectFit
                visible: false
            }

            MultiEffect {
                    x: parent.width * 0.02  // уменьшить и подвинуть, чтобы был зазор между лепестками
                    width: parent.width * 0.98
                    height: parent.height * 0.98
                    source: image

                    colorization: 1.0
                    colorizationColor: root.hoveredSector === index ? "red" : "white"
                }

            Rectangle{
                // anchors.centerIn: parent
                x: root.width / 4.5
                y: root.width / 8
                color: root.hoveredSector === index ? "white" : "black"
                width: root.width / 6
                height: root.width / 6
                radius: root.width / 12

                Image
                {
                    // fillMode: Image.PreserveAspectFit
                    anchors.centerIn: parent
                    width: parent.width / 2
                    height: parent.width / 2
                    source: modelData.icon
                    rotation: - index*(360/repeater.count)
                }
            }
        }
    }

    Rectangle
    {
        width: root.width / 2
        height: root.width / 2
        anchors.centerIn: parent
        radius: root.width / 4
        color: "white"
        opacity: root.hoveredSector === -1 ? 0.5 : 0.8
        id: centerRect

        Text{
            anchors.centerIn: parent
            text: hoveredSector !== -1 ? root.model[hoveredSector].text : "---"
            font.pixelSize: 28
        }

        HoverHandler {
                id: centerHover
                blocking: true
            }

        TapHandler {
            onTapped: console.log("center")
        }
    }
}

