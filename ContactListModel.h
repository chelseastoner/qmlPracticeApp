#pragma once

#include <QAbstractListModel>
#include <QVector>

class ContactListModel : public QAbstractListModel
{
    Q_OBJECT

public:
    enum ContactRoles { // Question: why does QAbstractListModel use "roles" to access data?
        NameRole = Qt::UserRole + 1,
        NumberRole
    };

    explicit ContactListModel(QObject *parent = nullptr);

    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;

    Q_INVOKABLE void addContact(const QString &name, const QString &number);

protected:
    QHash<int, QByteArray> roleNames() const override;

private:
    struct Contact {
        QString name;
        QString number;
    };

    QVector<Contact> m_contacts;
};
