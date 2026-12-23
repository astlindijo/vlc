// SPDX-License-Identifier: GPL-2.0-or-later
import QtQuick
import QtTest
import "../player/qml" as PlayerUI

TestCase {
    name: "SeekPreview"
    PlayerUI.SeekPreview {
        id: preview
        width: 200
        height: 4
        position: 0.25
        targetX: 0
        color: "white"
    }

    function test_range_data() {
        return [
            { tag: "ahead", x: 150, start: 50, span: 100, target: 0.75 },
            { tag: "behind", x: 20, start: 20, span: 30, target: 0.1 },
            { tag: "current", x: 50, start: 50, span: 0, target: 0.25 },
            { tag: "before start", x: -20, start: 0, span: 50, target: 0 },
            { tag: "past end", x: 220, start: 50, span: 150, target: 1 }
        ]
    }

    function test_range(data) {
        preview.targetX = data.x
        compare(preview.targetPosition, data.target)
        compare(preview.rangeStart, data.start)
        compare(preview.rangeWidth, data.span)
    }

    function test_resize() {
        preview.targetX = 80
        preview.width = 0
        compare(preview.targetPosition, 0)
        compare(preview.rangeWidth, 0)
        preview.width = 200
        compare(preview.targetPosition, 0.4)
    }
}
