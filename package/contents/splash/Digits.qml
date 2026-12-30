// SPDX-FileCopyrightText: 2026 ARVV-source
// SPDX-License-Identifier: GPL-3.0-or-later
// Numbers made of squares, so no font is needed. Each row of a figure is a number: its bits are the squares.
import QtQuick

Row {
    id: digits
    property string text
    property int dot: 3 // size of one square
    property color color: "white"
    readonly property var figures: ({
        "0": [14, 17, 19, 21, 25, 17, 14], "1": [4, 12, 4, 4, 4, 4, 31], "2": [14, 17, 1, 6, 8, 17, 31],
        "3": [14, 17, 1, 6, 1, 17, 14], "4": [3, 5, 9, 17, 31, 1, 1], "5": [31, 16, 30, 1, 1, 17, 14],
        "6": [6, 8, 16, 30, 17, 17, 14], "7": [31, 17, 1, 2, 4, 4, 4], "8": [14, 17, 17, 14, 17, 17, 14],
        "9": [14, 17, 17, 15, 1, 2, 12], "%": [17, 18, 2, 4, 8, 9, 17]
    })
    spacing: dot

    Repeater {
        model: digits.text.length
        Grid {
            id: figure
            required property int index
            readonly property var rows: digits.figures[digits.text[index]] || []
            columns: 5
            Repeater {
                model: 35
                Rectangle {
                    required property int index
                    width: digits.dot; height: digits.dot
                    color: (figure.rows[Math.floor(index / 5)] >> (4 - index % 5)) & 1 ? digits.color : "transparent"
                }
            }
        }
    }
}
