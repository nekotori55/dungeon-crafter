cmake_minimum_required(VERSION 3.16)

set(project DungeonCrafter)
project(${project} VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Dependencies
find_package(Qt6 REQUIRED COMPONENTS Quick)
set(libs PRIVATE Qt6::Quick)

qt_standard_project_setup(REQUIRES 6.10)

qt_add_executable(${project}
    main.cpp
)

qt_add_qml_module(${project}
    URI dungeon_crafter
    QML_FILES
        Main.qml
        SOURCES
)

set_target_properties(${project} PROPERTIES
    WIN32_EXECUTABLE TRUE
    # define a predictable name
    OUTPUT_NAME "dungeon-crafter-app"
)

target_link_libraries(${project} ${libs})

install(TARGETS ${project}
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)

# Tests
include(CTest)
if (BUILD_TESTING)
   add_subdirectory(tests)
endif()

