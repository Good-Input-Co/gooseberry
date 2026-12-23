// SPDX-License-Identifier: GPL-2.0-or-later
#pragma once

#include <QByteArray>
#include <QObject>
#include <QString>

namespace Gooseberry {

// How tall the band is that Shuffle's dock reserves along the bottom of a
// display, read from its dockExtent on the session bus, as the desktop's
// search reads it, so the quick-note card stands where the search does.
// Without the dock, on any other desktop, the height is 0.
class DockBand : public QObject
{
    Q_OBJECT
    Q_PROPERTY(int height READ height NOTIFY heightChanged)

public:
    explicit DockBand(QObject *parent = nullptr);

    int height() const { return m_height; }

    // Reads the band on the display of that name. One dock answers, for the
    // display it presents; the others are its copies, so a display it says
    // nothing about takes the same band.
    void read(const QString &outputName);

    // Whether a payload is a dockExtent answer of the known schema.
    static bool isExtent(const QByteArray &payload);
    // The band's height from one; 0 where no dock presents, or for a payload
    // of another schema or version, or unreadable.
    static int heightFrom(const QByteArray &payload);

Q_SIGNALS:
    void heightChanged();

private:
    void ask(const QString &outputName, quint64 generation);
    void setHeight(int height);

    int m_height = 0;
    quint64 m_generation = 0;
};

} // namespace Gooseberry
