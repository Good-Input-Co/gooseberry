// SPDX-License-Identifier: GPL-2.0-or-later
import QtQuick
import org.kde.kirigami as Kirigami

// A glyph drawn in the same ink as the words beside it, muted or not.
// Kirigami draws an icon in a see-through colour as a solid one, darkened:
// light ink at two thirds comes out a flat grey. The colour is given whole,
// and the icon itself let through as much as the ink is.
Kirigami.Icon {
    property color ink: Kirigami.Theme.textColor

    color: Qt.rgba(ink.r, ink.g, ink.b, 1)
    opacity: ink.a
    isMask: true
}
