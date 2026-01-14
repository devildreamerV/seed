add_library(core STATIC
    src/app.cpp
    src/log.cpp
)

target_include_directories(core PUBLIC
    ${CMAKE_CURRENT_SOURCE_DIR}/include
)