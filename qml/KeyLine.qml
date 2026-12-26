// SPDX-License-Identifier: GPL-2.0-or-later
import QtQuick
import org.kde.kirigami as Kirigami

// The keyboard's place: a strong line round the control it is on, following
// the control's own outline. A tap never shows it.
Rectangle {
    property Item control: parent
    objectName: "keyLine"
    z: 10
    anchors.fill: parent
    radius: Math.min(height, width) / 2
    color: "transparent"
    border.width: 2
    border.color: Kirigami.Theme.textColor
    visible: control.visualFocus === undefined ? control.activeFocus : control.visualFocus
}
