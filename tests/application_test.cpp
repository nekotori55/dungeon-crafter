#include <QtTest>

class ApplicationTest : public QObject
{
    Q_OBJECT

private slots:
    void exampleTest()
    {
        QCOMPARE(1, 1);
    }
};

QTEST_MAIN(ApplicationTest)
#include "application_test.moc"
