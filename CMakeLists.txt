cmake_minimum_required(VERSION 3.16)

project(gopro_desktop VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick WebEngineQuick VirtualKeyboard)

include(${Qt6Core_DIR}/Qt6CoreMacros.cmake OPTIONAL RESULT_VARIABLE _qt6_core_macros_loaded)

if(COMMAND qt_standard_project_setup)
    qt_standard_project_setup(REQUIRES 6.2)
else()
	message(WARNING "qt_standard_project_setup() not founded. Let's proceed!")
endif()

qt_add_executable(gopro_desktop_app
    src/main.cpp
)


# qt_add_qml_module(gopro_desktop_app
#     URI gopro.desktop
#     VERSION 1.0
#     QML_FILES
#         qml/Main.qml
#         qml/Mainmenu.qml
#         qml/Manipolo.qml
#         qml/Guanti.qml
#         qml/Elettrodi.qml
#     RESOURCES
#         img/elettrodi.png
#         img/guanti.png
#         img/manipolo.png
#         img/icone/Back.png
#         img/icone/Background_1.png
#         img/icone/Info.png
#         img/icone/alarm.png
#         img/icone/Option.png
#         img/icone/Select_handpiece_old.png
#         img/icone/Select_patch.png
#)

target_link_libraries(gopro_desktop_app PRIVATE Qt6::Quick Qt6::WebEngineQuick Qt6::VirtualKeyboard)

