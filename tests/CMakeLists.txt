find_package(Qt6 REQUIRED COMPONENTS Test)

add_executable(tests
    application_test.cpp
)

add_test(
    NAME ApplicationFunctionalTest
    COMMAND tests
)

target_link_libraries(tests ${libs} Qt6::Test ${QT_LIBRARIES} ${QT_QTTEST_LIBRARY})
