// SPDX-License-Identifier: GPL-2.0-or-later
// What a request about a window tells the rest of Gooseberry while the list
// of open windows is read anew under it. Opening the quick-note card reads
// that list again, and the desktop bus, which is told of every signal last,
// then reads what the signal carried.
#include "NoteStore.h"
#include "StuckNotes.h"
#include "TestHome.h"
#include "WindowContext.h"

#include <QGuiApplication>
#include <QTest>

using namespace Gooseberry;

namespace {

OpenWindow openWindow(const QString &id, const QString &window, const QString &app)
{
    OpenWindow open;
    open.ids = {id};
    open.caption = window;
    open.window = window;
    open.app = app;
    return open;
}

// Windows as the test sets them, a list of its own each time it is asked, as
// the desktop's is.
class FakeWindows : public WindowContext
{
public:
    FakeWindows()
        : WindowContext(QStringLiteral("io.github.carlsonjm.Gooseberry"))
    {
    }

    QList<OpenWindow> windows() const override
    {
        return {openWindow(QStringLiteral("{11111111-1111-1111-1111-111111111111}"), document, QStringLiteral("org.kde.kate"))};
    }

    QString document = QStringLiteral("plan.md");
};

} // namespace

class StuckRequestsTest : public QObject
{
    Q_OBJECT

public:
    explicit StuckRequestsTest(TestHome *home)
        : m_home(home)
    {
    }

private:
    TestHome *m_home;

private Q_SLOTS:
    void newNoteNamesItsWindowToEveryListener()
    {
        NoteStore store(m_home->notesFolder());
        QVERIFY(store.open());
        FakeWindows windows;
        StuckNotes stuck(&store, &windows, {});

        // The first listener opens the card, as the shell does, and the list
        // of windows is read again.
        QList<QList<OpenWindow>> since;
        connect(&stuck, &StuckNotes::newRequested, this, [&] {
            windows.document = QStringLiteral("other.md");
            stuck.setCardOpen(true);
            // Lists made since take the room of the one let go.
            for (int i = 0; i < 16; ++i) {
                since.append(windows.windows());
            }
        });
        // One told after it, as the desktop bus is, still reads the window
        // the note was asked for on.
        QStringList told;
        connect(&stuck, &StuckNotes::newRequested, this, [&told](const QString &window, const QString &app) {
            told = {window, app};
        });

        QVERIFY(stuck.NewOn(QString(), QStringLiteral("plan.md"), QStringLiteral("org.kde.kate")));
        QCOMPARE(told, QStringList({QStringLiteral("plan.md"), QStringLiteral("org.kde.kate")}));
    }
};

int main(int argc, char *argv[])
{
    TestHome home;
    QGuiApplication app(argc, argv);
    StuckRequestsTest test(&home);
    return QTest::qExec(&test, argc, argv);
}

#include "tst_stuck_requests.moc"
