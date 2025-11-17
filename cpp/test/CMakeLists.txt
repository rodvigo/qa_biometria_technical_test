enable_testing()

# Force static libraries for GTest on Windows/MinGW
if(WIN32 AND MINGW)
    set(CMAKE_FIND_LIBRARY_SUFFIXES ".a")
endif()

find_package(GTest REQUIRED)
include_directories(${GTEST_INCLUDE_DIRS})
add_executable(bio_tests bio_tests.cpp)

# Link with GTest static libraries
target_link_libraries(bio_tests PRIVATE
    biometrics
    GTest::gtest
    GTest::gtest_main
)

# Add static linking flags for Windows/MinGW
if(WIN32 AND MINGW)
    target_link_options(bio_tests PRIVATE -static-libgcc -static-libstdc++)
    target_link_libraries(bio_tests PRIVATE ws2_32)
endif()

add_test(NAME bio_tests COMMAND bio_tests)
