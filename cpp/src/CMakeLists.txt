add_library(biometrics STATIC biometrics.cpp)
target_include_directories(biometrics PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})
