#include "ContactListModel.h"

ContactListModel::ContactListModel(QObject *parent)
    : QAbstractListModel(parent)
    , m_contacts{
          {"Bill Smith", "555 3264"},
          {"John Brown", "555 8426"},
          {"Sam Wise", "555 0473"}
      }
{
}

int ContactListModel::rowCount(const QModelIndex &parent) const
{
    if (parent.isValid()) {
        return 0;
    }

    return m_contacts.size();
}

QVariant ContactListModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid() || index.row() < 0 || index.row() >= m_contacts.size()) {
        return {};
    }

    const Contact &contact = m_contacts.at(index.row());
    switch (role) {
    case NameRole:
        return contact.name;
    case NumberRole:
        return contact.number;
    default:
        return {};
    }
}

QHash<int, QByteArray> ContactListModel::roleNames() const
{
    return {
        {NameRole, "name"},
        {NumberRole, "number"}
    };
}

void ContactListModel::addContact(const QString &name, const QString &number)
{
    beginInsertRows(QModelIndex(), m_contacts.size(), m_contacts.size());
    m_contacts.append({name, number});
    endInsertRows();
}
