// SPDX-License-Identifier: GPL-2.0-or-later
#include "DockBand.h"

#include <QDBusConnection>
#include <QDBusError>
#include <QDBusMessage>
#include <QDBusPendingCallWatcher>
#include <QDBusPendingReply>
#include <QJsonDocument>
#include <QJsonObject>

#include <algorithm>

namespace Gooseberry {

DockBand::DockBand(QObject *parent)
    : QObject(parent)
{
}

bool DockBand::isExtent(const QByteArray &payload)
{
    const QJsonObject extent = QJsonDocument::fromJson(payload).object();
    return extent.value(QStringLiteral("schema")).toString() == QStringLiteral("co.goodinput.shuffle.dock-extent")
        && extent.value(QStringLiteral("version")).toInt() == 1;
}

int DockBand::heightFrom(const QByteArray &payload)
{
    const QJsonObject extent = QJsonDocument::fromJson(payload).object();
    if (!isExtent(payload) || !extent.value(QStringLiteral("presenting")).toBool()) {
        return 0;
    }
    return std::max(0, extent.value(QStringLiteral("band")).toObject().value(QStringLiteral("height")).toInt());
}

void DockBand::read(const QString &outputName)
{
    ask(outputName, ++m_generation);
}

void DockBand::ask(const QString &outputName, quint64 generation)
{
    QDBusMessage request = QDBusMessage::createMethodCall(QStringLiteral("co.goodinput.BottomSurface"), QStringLiteral("/BottomSurface"),
                                                          QStringLiteral("co.goodinput.BottomSurface"), QStringLiteral("dockExtent"));
    request << outputName;
    auto *watcher = new QDBusPendingCallWatcher(QDBusConnection::sessionBus().asyncCall(request, 250), this);
    connect(watcher, &QDBusPendingCallWatcher::finished, this, [this, watcher, outputName, generation] {
        watcher->deleteLater();
        if (generation != m_generation) {
            return;
        }
        const QDBusPendingReply<QString> reply = *watcher;
        if (reply.isError()) {
            // A dock too slow to answer keeps the band already known; none on
            // the bus has none.
            if (reply.error().type() == QDBusError::ServiceUnknown) {
                setHeight(0);
            }
            return;
        }
        const QByteArray payload = reply.value().toUtf8();
        if (!outputName.isEmpty() && !payload.isEmpty() && !isExtent(payload)) {
            ask(QString(), generation);
            return;
        }
        setHeight(heightFrom(payload));
    });
}

void DockBand::setHeight(int height)
{
    if (height != m_height) {
        m_height = height;
        Q_EMIT heightChanged();
    }
}

} // namespace Gooseberry
