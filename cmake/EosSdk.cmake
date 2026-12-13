# SPDX-License-Identifier: MIT
# Imports the Windows x86 or x64 EOS SDK library as the target Eos::Sdk.

if (CMAKE_SIZEOF_VOID_P EQUAL 8)
    set(eosPlatform Win64)
    set(eosArchitecture x64)
else()
    set(eosPlatform Win32)
    set(eosArchitecture x86)
endif()
set(GENONLINE_EOS_SDK_RUNTIME "${GENONLINE_EOS_SDK_DIR}/Bin/EOSSDK-${eosPlatform}-Shipping.dll")
set(GENONLINE_EOS_SDK_IMPLIB "${GENONLINE_EOS_SDK_DIR}/Lib/EOSSDK-${eosPlatform}-Shipping.lib")

foreach(required "${GENONLINE_EOS_SDK_DIR}/Include/eos_sdk.h" "${GENONLINE_EOS_SDK_RUNTIME}" "${GENONLINE_EOS_SDK_IMPLIB}")
    if (NOT EXISTS "${required}")
        message(FATAL_ERROR "The EOS SDK is incomplete for Windows ${eosArchitecture}: ${required} is missing. Set GENONLINE_EOS_SDK_DIR to a folder with Include, Lib and Bin.")
    endif()
endforeach()

add_library(eos_sdk SHARED IMPORTED GLOBAL)
set_target_properties(eos_sdk PROPERTIES
    IMPORTED_LOCATION "${GENONLINE_EOS_SDK_RUNTIME}"
    IMPORTED_IMPLIB "${GENONLINE_EOS_SDK_IMPLIB}"
    INTERFACE_INCLUDE_DIRECTORIES "${GENONLINE_EOS_SDK_DIR}/Include")
add_library(Eos::Sdk ALIAS eos_sdk)
