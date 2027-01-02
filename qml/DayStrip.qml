// SPDX-License-Identifier: GPL-2.0-or-later
import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.kde.kirigami as Kirigami

// The planner's week, two days back to four ahead. The chosen day turns over to
// the board's own colours; a day with notes planned carries a dot. A carried
// note let go on a day is planned for it.
Row {
    id: strip

    required property QtObject planner

    signal noteDropped(string id, date day)
    // The mock-up's mark for what is planned.
    // The planned mark: one yellow, its shade picked by the ground.
    readonly property color mark: Kirigami.Theme.backgroundColor.hslLightness < 0.5 ? "#F5B83D" : "#9A6700"

    spacing: 6

    function focusDay(place) {
        Qt.callLater(() => {
            const day = days.itemAt(place);
            if (day)
                day.forceActiveFocus(Qt.TabFocusReason);
        });
    }

    Repeater {
        id: days
        model: strip.planner.strip
        delegate: QQC2.AbstractButton {
            id: day
            required property var modelData
            required property int index
            readonly property bool chosen: modelData.chosen
            objectName: "day-" + Qt.formatDate(modelData.date, "yyyy-MM-dd")
            width: 64
            height: Letters.room(64)
            focusPolicy: Qt.TabFocus
            Keys.onReturnPressed: click()
            Keys.onEnterPressed: click()
            KeyLine { radius: 14 }
            Accessible.name: Qt.locale().toString(modelData.date, i18nc("@label the format of a day, as Qt spells it", "dddd d MMMM"))
            Accessible.role: Accessible.RadioButton
            Accessible.checked: chosen
            onClicked: {
                // The week is drawn afresh; the keys stay on the day chosen.
                const place = day.activeFocus ? day.index : -1;
                strip.planner.day = modelData.date;
                if (place >= 0)
                    strip.focusDay(place);
            }
            DropArea {
                id: dropHere
                anchors.fill: parent
                keys: ["gooseberry-note"]
                onDropped: drop => {
                    drop.accept();
                    const id = drop.source.noteId;
                    const date = day.modelData.date;
                    Qt.callLater(() => strip.noteDropped(id, date));
                }
            }
            background: Rectangle {
                radius: 14
                color: day.chosen ? Kirigami.Theme.textColor
                                  : Qt.alpha(Kirigami.Theme.textColor, day.down ? 0.14 : 0.06)
                border.width: dropHere.containsDrag ? 2 : 0
                border.color: Kirigami.Theme.highlightColor
            }
            contentItem: Item {
                Column {
                    anchors.centerIn: parent
                    spacing: 2
                    QQC2.Label {
                        anchors.horizontalCenter: parent.horizontalCenter
                        textFormat: Text.PlainText
                        text: Qt.locale().toString(day.modelData.date, "ddd").toUpperCase()
                        font.pixelSize: Letters.size(11)
                        font.weight: Font.Bold
                        color: day.chosen ? Kirigami.Theme.backgroundColor : Kirigami.Theme.textColor
                    }
                    QQC2.Label {
                        anchors.horizontalCenter: parent.horizontalCenter
                        textFormat: Text.PlainText
                        text: day.modelData.date.getDate()
                        font.pixelSize: Letters.size(20)
                        font.weight: Font.Bold
                        color: day.chosen ? Kirigami.Theme.backgroundColor : Kirigami.Theme.textColor
                    }
                    Rectangle {
                        objectName: "planned"
                        anchors.horizontalCenter: parent.horizontalCenter
                        width: 5
                        height: 5
                        radius: 3
                        color: strip.mark
                        visible: day.modelData.planned
                    }
                }
            }
        }
    }
}
