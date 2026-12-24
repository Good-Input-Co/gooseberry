// SPDX-License-Identifier: GPL-2.0-or-later
import QtQuick
import org.kde.kirigami as Kirigami
import co.goodinput.topbar
import "qrc:/goodinput/topbar"

// The board in a window of its own, as Gooseberry's own entry opens it, so it
// can stand as a card beside the work. The window's own bar runs along its
// top: Notes' icon, the search field, the window's buttons.
Kirigami.ApplicationWindow {
    id: root

    required property QtObject shell

    objectName: "boardWindow"
    title: Qt.application.displayName
    width: 1100
    height: 720
    minimumWidth: 600
    minimumHeight: 420
    visible: false
    flags: Qt.Window | Qt.FramelessWindowHint
    pageStack.globalToolBar.style: Kirigami.ApplicationHeaderStyle.None
    // One page: a sideways swipe is the places row's, not the page stack's.
    pageStack.interactive: false

    // The board starts on Today, or on the place a note sits in.
    function present(place) {
        board.reset();
        if (place) {
            board.notes.place = place;
        }
        visible = true;
        raise();
        requestActivate();
    }

    pageStack.initialPage: Kirigami.Page {
        padding: 0
        globalToolBarStyle: Kirigami.ApplicationHeaderStyle.None

        BoardView {
            id: board
            anchors.fill: parent
            anchors.topMargin: windowBar.tall
            shell: root.shell
            bar: searchRoom
        }

        TopBar {
            id: windowBar
            window: root
            icon: "qrc:/goodinput/io.github.carlsonjm.Gooseberry.svg"
            name: root.title
            named: !WindowMenu.namedElsewhere && width >= 900
            ink: Kirigami.Theme.textColor
            ground: "transparent"
            family: Kirigami.Theme.defaultFont.family
            words: ({
                menu: i18n("%1, window menu", name),
                minimize: i18n("Minimize"),
                maximize: i18n("Maximize"),
                restore: i18n("Restore size"),
                close: i18n("Close")
            })

            // In the middle of a wide window; in a narrow one all the room but a
            // piece of bar to hold the window by.
            Item {
                id: searchRoom
                readonly property bool wide: windowBar.width >= 900
                x: wide ? Math.round((windowBar.width - width) / 2) - parent.x : 8
                y: 4
                width: wide ? 500 : parent.width - 64
                height: 36
            }
        }
    }
}
