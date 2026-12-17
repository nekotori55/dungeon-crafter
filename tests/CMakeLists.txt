find_package(Qt6 REQUIRED COMPONENTS Test)

enable_testing()

set(CMAKE_AUTOMOC ON)

add_executable(ExampleTest
    ExampleTest.cpp
)

target_link_libraries(ExampleTest ${libs} Qt6::Test)

add_test(
    NAME ExampleTest
    COMMAND ExampleTest
)
