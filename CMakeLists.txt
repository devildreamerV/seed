cmake_minimum_required(VERSION 3.20)
project(seed LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

option(SEED_BUILD_TESTS "Build developer tests" OFF)

add_subdirectory(core)
add_subdirectory(app)
#add_subdirectory(modules)

if(SEED_BUILD_TESTS)
    add_subdirectory(test)
endif()