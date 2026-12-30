// SPDX-FileCopyrightText: 2025 Samsu-F
// SPDX-FileCopyrightText: 2026 ARVV-source
// SPDX-License-Identifier: GPL-3.0-or-later
// The chunks of a new world, generated from the center out.
import QtQuick

Image {
    id: root
    source: "images/background.png"
    fillMode: Image.PreserveAspectCrop

    // Plasma sets it from 1 to 6. The first ones pass in an instant, so the animation runs on its own
    // and this only hurries the end.
    property int stage
    onStageChanged: if (stage >= 6) { slow.stop(); finish.start(); }

    property real progress: 0 // from 0 to 1
    NumberAnimation { id: slow; target: root; property: "progress"; from: 0; to: 0.96; duration: 9000; easing.type: Easing.OutQuad; running: true }
    NumberAnimation { id: finish; target: root; property: "progress"; to: 1; duration: 350 }

    FontLoader { id: pixelFont; source: "resources/MinecraftRegular-Bmg3.otf" }

    Text {
        anchors { horizontalCenter: parent.horizontalCenter; bottom: map.top; bottomMargin: map.cell * 2 }
        text: Math.floor(root.progress * 100) + "%"
        color: "white"
        style: Text.Raised
        styleColor: "#3f3f3f"
        font { family: pixelFont.name; pixelSize: Math.round(root.height * 0.026) }
    }

    Rectangle { anchors { fill: map; margins: -map.cell } color: "black" }
    Grid {
        id: map
        anchors.centerIn: parent
        readonly property int side: 23
        readonly property int cell: Math.max(4, Math.round(root.height * 0.0085))
        columns: side

        Repeater {
            model: map.side * map.side
            Rectangle {
                required property int index
                readonly property int dx: Math.abs(index % map.side - (map.side - 1) / 2)
                readonly property int dy: Math.abs(Math.floor(index / map.side) - (map.side - 1) / 2)
                readonly property real far: Math.max(dx, dy) / ((map.side - 1) / 2) // square rings, from 0 to 1
                readonly property real luck: { const n = Math.sin(index * 12.9898 + 4.1414) * 43758.5453; return n - Math.floor(n); } // some disorder, always the same
                // The grey ones spread first; behind them come the rest of the steps, with the colors of the game
                readonly property real grey: root.progress - far * 0.26 - luck * 0.03
                readonly property real rest: (root.progress - 0.10 - far * 0.58 - luck * 0.06) / 0.26
                readonly property int step: rest > 0 ? Math.min(11, 2 + Math.floor(rest * 10)) : grey > 0.04 ? 1 : grey > 0 ? 0 : -1
                width: map.cell; height: map.cell
                color: step < 0 ? "transparent" : ["#545454", "#999999", "#5f6191", "#80b252", "#d1d1d1", "#726809", "#303572", "#21c600", "#cccccc", "#ffe0a0", "#f26060", "#ffffff"][step]
            }
        }
    }
}
