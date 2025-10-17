cmake_minimum_required(VERSION 3.22.1)

project("leakyapp")

add_library(
    leakyapp
    SHARED
    native-leak.cpp
)

find_library(
    log-lib
    log
)

target_link_libraries(
    leakyapp
    ${log-lib}
    android
)
