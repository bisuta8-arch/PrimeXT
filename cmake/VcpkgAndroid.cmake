#
# VcpkgAndroid.cmake
#
# Helper script when using vcpkg with CMake. It is triggered via VCPKG_TARGET_ANDROID.
# It maps the Android ABI to a vcpkg triplet and chainloads the Android NDK toolchain.

if(VCPKG_TARGET_ANDROID)
    # Android Gradle Plugin versions differ in which NDK environment variable they
    # export. Accept both documented spellings, preferring ANDROID_NDK_HOME.
    if(DEFINED ENV{ANDROID_NDK_HOME} AND NOT "$ENV{ANDROID_NDK_HOME}" STREQUAL "")
        set(_PRIMEXT_ANDROID_NDK "$ENV{ANDROID_NDK_HOME}")
    elseif(DEFINED ENV{ANDROID_NDK_ROOT} AND NOT "$ENV{ANDROID_NDK_ROOT}" STREQUAL "")
        set(_PRIMEXT_ANDROID_NDK "$ENV{ANDROID_NDK_ROOT}")
    else()
        message(FATAL_ERROR
            "Android NDK not found. Set ANDROID_NDK_HOME or ANDROID_NDK_ROOT "
            "to the installed Android NDK directory.")
    endif()

    if(NOT EXISTS "${_PRIMEXT_ANDROID_NDK}/build/cmake/android.toolchain.cmake")
        message(FATAL_ERROR
            "Invalid Android NDK path: ${_PRIMEXT_ANDROID_NDK} "
            "(build/cmake/android.toolchain.cmake was not found)")
    endif()

    if(ANDROID_ABI STREQUAL "arm64-v8a")
        set(VCPKG_TARGET_TRIPLET "arm64-android" CACHE STRING "" FORCE)
    elseif(ANDROID_ABI STREQUAL "armeabi-v7a")
        set(VCPKG_TARGET_TRIPLET "arm-neon-android" CACHE STRING "" FORCE)
    elseif(ANDROID_ABI STREQUAL "x86_64")
        set(VCPKG_TARGET_TRIPLET "x64-android" CACHE STRING "" FORCE)
    elseif(ANDROID_ABI STREQUAL "x86")
        set(VCPKG_TARGET_TRIPLET "x86-android" CACHE STRING "" FORCE)
    else()
        message(FATAL_ERROR
            "Unsupported ANDROID_ABI=''${ANDROID_ABI}''. "
            "Supported ABIs: arm64-v8a, armeabi-v7a, x86_64, x86.")
    endif()

    message(STATUS "PrimeXT Android ABI: ${ANDROID_ABI}")
    message(STATUS "PrimeXT vcpkg triplet: ${VCPKG_TARGET_TRIPLET}")

    set(VCPKG_CHAINLOAD_TOOLCHAIN_FILE
        "${_PRIMEXT_ANDROID_NDK}/build/cmake/android.toolchain.cmake")

    set(VCPKG_INSTANCE_PATH "")
    get_vcpkg_instance_path(VCPKG_INSTANCE_PATH)
    set(CMAKE_TOOLCHAIN_FILE "${VCPKG_INSTANCE_PATH}")

    message(STATUS "PrimeXT vcpkg toolchain: ${CMAKE_TOOLCHAIN_FILE}")
    message(STATUS "PrimeXT Android toolchain: ${VCPKG_CHAINLOAD_TOOLCHAIN_FILE}")
endif()
