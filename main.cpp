#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>

#include "ContactListModel.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    ContactListModel contactModel;
    engine.rootContext()->setContextProperty("contactModel", &contactModel);

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("PracticeApp", "Main");

    return QGuiApplication::exec();
}
