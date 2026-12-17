#include <QtTest>

// A meaningless test just to test that testing works correctly
class ExampleTest : public QObject
{
    Q_OBJECT

private slots:
    void exampleTest()
    {
        QCOMPARE(1, 1);
    }
};

QTEST_MAIN(ExampleTest)
#include "ExampleTest.moc"
