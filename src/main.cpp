#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include "counter.h"

int main(int argc, char *argv[]) {
    /* Initiate GUI */
    QGuiApplication app(argc, argv);

    /* Instance counter */
    Counter counterLogic;

    /* QML Engine */
    QQmlApplicationEngine engine;

    /* Assign the backend to the QML engine */
    engine.rootContext()->setContextProperty("counterBackend", &counterLogic);

    /* Path to the UI QML */
    const QUrl url(u"qrc:/qt/qml/counter/app/assets/ui/test.qml"_qs);
    
    /* Connect the UI QML to backend */
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
        &app, [url](QObject *obj, const QUrl &objUrl) {
            if (!obj && url == objUrl) QCoreApplication::exit(-1);
        }, Qt::QueuedConnection);
    
    /* Load to UI */
    engine.load(url);
    
    /* Return with the APP */
    return app.exec();
}
