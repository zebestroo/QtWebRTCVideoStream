#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QtWebEngineQuick>
#include <QDir>
#include <QFileInfo>

int main(int argc, char *argv[])
{
    QCoreApplication::setAttribute(Qt::AA_ShareOpenGLContexts);
    QtWebEngineQuick::initialize();
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;

    // Получаем путь к исполняемому файлу
    QString exePath = QCoreApplication::applicationDirPath();

    // Относительно него формируем путь к QML-файлу
    QString qmlPath = QDir(exePath).filePath("../qml/Main.qml");

    // Делаем его абсолютным
    QFileInfo qmlFileInfo(qmlPath);
    if (!qmlFileInfo.exists()) {
        qWarning("QML file not found: %s", qPrintable(qmlPath));
        return -1;
    }

    engine.load(QUrl::fromLocalFile(qmlFileInfo.absoluteFilePath()));

    if (engine.rootObjects().isEmpty())
        return -1;

    return app.exec();
}
