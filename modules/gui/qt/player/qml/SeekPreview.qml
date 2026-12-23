// SPDX-License-Identifier: GPL-2.0-or-later
import QtQuick

// Show the distance to the pointer without moving the playback handle.
Item {
    id: root

    required property real position
    required property real targetX
    required property color color

    readonly property real boundedX: Math.max(0, Math.min(width, targetX))
    readonly property real targetPosition: width > 0 ? boundedX / width : 0
    readonly property real rangeStart: Math.min(position * width, boundedX)
    readonly property real rangeWidth: Math.abs(position * width - boundedX)

    Rectangle {
        x: root.rangeStart
        width: root.rangeWidth
        height: root.height
        radius: height / 2
        color: root.color
        opacity: 0.4
    }

    Rectangle {
        anchors.verticalCenter: parent.verticalCenter
        width: Math.min(root.width, Math.max(1, root.height / 2))
        height: root.height * 2
        x: Math.max(0, Math.min(root.width - width, root.boundedX - width / 2))
        radius: width / 2
        color: root.color
    }
}
