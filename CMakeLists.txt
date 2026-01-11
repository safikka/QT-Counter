cmake_minimum_required(VERSION 3.16)
project(CounterApp VERSION 1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)

# Find package QT6
find_package(Qt6 REQUIRED COMPONENTS Core Gui Qml Quick)
qt_policy(SET QTP0001 NEW)

# Find header files
include_directories(include)

# Add Executable
qt_add_executable(CounterApp
    src/main.cpp
    src/counter.cpp
    include/counter.h
)

# Add QML module
qt_add_qml_module(CounterApp
    URI counter.app
    VERSION 1.0
    QML_FILES assets/ui/test.qml
)

# Linking Library
target_link_libraries(CounterApp PRIVATE 
    Qt6::Core 
    Qt6::Gui 
    Qt6::Qml 
    Qt6::Quick
)
