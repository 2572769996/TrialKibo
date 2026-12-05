cmake_minimum_required(VERSION 3.22)
project(TrialKibo LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

set(CABIRD_ROOT "${CMAKE_SOURCE_DIR}/../Cabbird-src/Cabbird-main" CACHE PATH "Cabbird source root (contains include/ and cmake/)")
if(NOT EXISTS "${CABIRD_ROOT}/include/cabbird/sdk/cpp.hpp")
    message(FATAL_ERROR "Cabbird SDK not found under CABIRD_ROOT=${CABIRD_ROOT}. Pass -DCABIRD_ROOT=...")
endif()

add_library(cabbird_sdk INTERFACE)
add_library(Cabbird::sdk ALIAS cabbird_sdk)
target_include_directories(cabbird_sdk INTERFACE
    "${CABIRD_ROOT}/include")

include("${CABIRD_ROOT}/cmake/sdk/CabbirdPlugin.cmake")

cabbird_add_plugin(trial_kibo
    SOURCES plugin.cpp
    MANIFEST manifest.json
    PACKAGE_NAME TrialKibo
    OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/TrialKibo")

target_compile_definitions(trial_kibo PRIVATE UNICODE _UNICODE WIN32_LEAN_AND_MEAN NOMINMAX)
if(MSVC)
    target_compile_options(trial_kibo PRIVATE /utf-8)
endif()
