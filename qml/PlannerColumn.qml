// SPDX-License-Identifier: GPL-2.0-or-later
import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.kde.kirigami as Kirigami

// The planner: the chosen day's notes with a time, in order, then the days
// ahead that have any. The next one still to come today stands out; one marked
// done says Done and is struck through. Tapping a row opens its note; the tick
// at its end marks it done, or not.
QQC2.ScrollView {
    id: column
    // Small grey words: the text colour at the suite's secondary step (75%
    // on Light, 66% on Dark), which keeps 4.5 to 1 where the theme's
    // disabled colour fell to 2.9 to 1.
    readonly property color quietText: Qt.rgba(Kirigami.Theme.textColor.r, Kirigami.Theme.textColor.g, Kirigami.Theme.textColor.b,
        Kirigami.Theme.textColor.hslLightness < 0.5 ? 0.75 : 0.66)

    required property QtObject shell
    readonly property QtObject planner: shell.planner
    // The planned mark: one yellow, its shade picked by the ground.
    readonly property color mark: Kirigami.Theme.backgroundColor.hslLightness < 0.5 ? "#F5B83D" : "#9A6700"
    // The desktop's short time, to the minute.
    readonly property string timeFormat: Qt.locale().timeFormat(Locale.ShortFormat).replace(/[:.]ss/, "")

    contentWidth: availableWidth

    function heading(day, first) {
        const words = day.today ? i18n("Today")
            : Math.abs(planner.today - day.date) < 7 * 86400000 ? Qt.locale().toString(day.date, "dddd")
            : Qt.locale().toString(day.date, i18nc("@label the format of a day, as Qt spells it", "d MMMM"));
        return (first ? i18n("Planner · %1", words) : words).toUpperCase();
    }

    ColumnLayout {
        width: column.availableWidth
        spacing: 10

        Repeater {
            model: column.planner.days
            delegate: ColumnLayout {
                id: dayBlock
                required property var modelData
                required property int index
                Layout.fillWidth: true
                Layout.topMargin: index > 0 ? 6 : 0
                spacing: 10

                QQC2.Label {
                    objectName: "plannerHeading"
                    Layout.bottomMargin: 4
                    textFormat: Text.PlainText
                    text: column.heading(dayBlock.modelData, dayBlock.index === 0)
                    font.pixelSize: Letters.size(13)
                    font.weight: Font.ExtraBold
                    font.letterSpacing: 0.8
                    color: column.quietText
                    Accessible.role: Accessible.Heading
                    Accessible.name: text
                }

                // A day with nothing planned says how to plan it.
                QQC2.Label {
                    objectName: "plannerEmpty"
                    visible: dayBlock.index === 0 && dayBlock.modelData.rows.length === 0
                    Layout.fillWidth: true
                    topPadding: 16
                    bottomPadding: 16
                    leftPadding: 16
                    rightPadding: 16
                    wrapMode: Text.Wrap
                    font.pixelSize: Letters.size(14)
                    color: column.quietText
                    textFormat: Text.PlainText
                    text: dayBlock.modelData.today
                        ? i18n("Nothing planned for today. Drag a note onto a day above to plan it.")
                        : i18n("Nothing planned for this day. Drag a note onto a day above to plan it.")
                    background: Rectangle {
                        radius: 12
                        color: "transparent"
                        border.width: 1
                        border.color: Qt.alpha(Kirigami.Theme.textColor, 0.18)
                    }
                }

                Repeater {
                    model: dayBlock.modelData.rows
                    delegate: Rectangle {
                        id: row
                        required property var modelData
                        objectName: "plan-" + modelData.id
                        Layout.fillWidth: true
                        implicitHeight: Math.max(48, content.implicitHeight + 24)
                        radius: 12
                        color: Qt.alpha(Kirigami.Theme.textColor, modelData.next ? 0.10 : 0.05)
                        border.width: modelData.next ? 1 : 0
                        border.color: Qt.alpha(Kirigami.Theme.textColor, 0.35)
                        Accessible.role: Accessible.Button
                        Accessible.name: modelData.title

                        TapHandler {
                            onTapped: column.shell.openNote(row.modelData.id)
                        }

                        RowLayout {
                            id: content
                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.top: parent.top
                            anchors.leftMargin: 14
                            anchors.rightMargin: 4
                            anchors.topMargin: 12
                            spacing: 14

                            QQC2.Label {
                                objectName: "planTime"
                                Layout.preferredWidth: 58
                                Layout.alignment: Qt.AlignTop
                                Layout.topMargin: 2
                                textFormat: Text.PlainText
                                text: row.modelData.done ? i18n("Done")
                                    : Qt.locale().toString(row.modelData.time, column.timeFormat)
                                font.pixelSize: Letters.size(13)
                                font.weight: row.modelData.next ? Font.ExtraBold : Font.Bold
                                color: row.modelData.next ? column.mark : column.quietText
                            }

                            ColumnLayout {
                                Layout.fillWidth: true
                                Layout.alignment: Qt.AlignTop
                                spacing: 6
                                QQC2.Label {
                                    objectName: "planTitle"
                                    Layout.fillWidth: true
                                    text: row.modelData.title
                                    textFormat: Text.PlainText
                                    wrapMode: Text.Wrap
                                    maximumLineCount: 3
                                    elide: Text.ElideRight
                                    font.pixelSize: Letters.size(15)
                                    font.weight: Font.DemiBold
                                    font.strikeout: row.modelData.done
                                    color: row.modelData.done ? Kirigami.Theme.disabledTextColor : Kirigami.Theme.textColor
                                }
                                Rectangle {
                                    implicitHeight: 24
                                    implicitWidth: Math.min(place.implicitWidth, content.width - 140)
                                    radius: 12
                                    color: Qt.alpha(Kirigami.Theme.textColor, 0.10)
                                    QQC2.Label {
                                        id: place
                                        anchors.fill: parent
                                        leftPadding: 9
                                        rightPadding: 9
                                        verticalAlignment: Text.AlignVCenter
                                        textFormat: Text.PlainText
                                        text: row.modelData.place
                                        elide: Text.ElideRight
                                        font.pixelSize: Letters.size(11)
                                        font.weight: Font.Bold
                                        color: Kirigami.Theme.textColor
                                        opacity: 0.8
                                    }
                                }
                            }

                            QQC2.AbstractButton {
                                id: tick
                                objectName: "planDone"
                                Layout.alignment: Qt.AlignVCenter
                                Layout.topMargin: -12
                                implicitWidth: 44
                                implicitHeight: 44
                                focusPolicy: Qt.TabFocus
                                Keys.onReturnPressed: click()
                                Keys.onEnterPressed: click()
                                KeyLine {}
                                enabled: !row.modelData.readOnly
                                Accessible.role: Accessible.CheckBox
                                Accessible.checked: row.modelData.done
                                Accessible.name: i18n("Done")
                                onClicked: column.planner.setDone(row.modelData.id, !row.modelData.done)
                                contentItem: Item {
                                    Rectangle {
                                        anchors.centerIn: parent
                                        width: 26
                                        height: 26
                                        radius: 13
                                        color: row.modelData.done ? Kirigami.Theme.textColor : "transparent"
                                        border.width: row.modelData.done ? 0 : 2
                                        border.color: Qt.alpha(Kirigami.Theme.textColor, tick.down ? 0.8 : 0.45)
                                        QQC2.Label {
                                            anchors.centerIn: parent
                                            visible: row.modelData.done
                                            text: "✓"
                                            font.pixelSize: Letters.size(16)
                                            font.weight: Font.Bold
                                            color: Kirigami.Theme.backgroundColor
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
