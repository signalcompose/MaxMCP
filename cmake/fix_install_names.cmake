# fix_install_names.cmake
# Dynamically detects and fixes dylib install names for macOS bundles
#
# Purpose:
#   macOS dylibs have embedded "install names" that specify where the loader
#   should find dependencies at runtime. When bundling Homebrew libraries,
#   these paths reference system locations (/opt/homebrew/...) that won't
#   exist on other machines. This script rewrites them to use @loader_path
#   for portable, self-contained bundles.
#
# Required variables (passed via -D):
#   BUNDLE_DIR       - Path to the .mxo bundle
#   OUTPUT_NAME      - Name of the executable (e.g., "maxmcp")
#   LWS_DYLIB_NAME   - libwebsockets dylib filename (e.g., "libwebsockets.20.dylib")
#   SSL_DYLIB_NAME   - libssl dylib filename (e.g., "libssl.3.dylib")
#   CRYPTO_DYLIB_NAME - libcrypto dylib filename (e.g., "libcrypto.3.dylib")
#   LWS_DYLIB        - Full path to source libwebsockets dylib
#   SSL_DYLIB        - Full path to source libssl dylib
#   CRYPTO_DYLIB     - Full path to source libcrypto dylib

cmake_minimum_required(VERSION 3.19)

# Validate required variables
foreach(REQUIRED_VAR BUNDLE_DIR OUTPUT_NAME LWS_DYLIB_NAME SSL_DYLIB_NAME CRYPTO_DYLIB_NAME LWS_DYLIB SSL_DYLIB CRYPTO_DYLIB)
    if(NOT DEFINED ${REQUIRED_VAR} OR "${${REQUIRED_VAR}}" STREQUAL "")
        message(FATAL_ERROR "Required variable ${REQUIRED_VAR} is not set or empty")
    endif()
endforeach()

# Helper: Get install name (ID) of a dylib using otool -D
function(get_dylib_id DYLIB_PATH RESULT_VAR)
    execute_process(
        COMMAND otool -D "${DYLIB_PATH}"
        OUTPUT_VARIABLE OTOOL_OUTPUT
        OUTPUT_STRIP_TRAILING_WHITESPACE
        RESULT_VARIABLE OTOOL_RESULT
    )
    if(NOT OTOOL_RESULT EQUAL 0)
        message(FATAL_ERROR "otool -D failed for ${DYLIB_PATH}")
    endif()
    # Output format from otool -D:
    # <filename>:
    # <install_name>
    string(REGEX MATCH "\n([^\n]+)$" MATCH "${OTOOL_OUTPUT}")
    string(STRIP "${CMAKE_MATCH_1}" INSTALL_NAME)
    if("${INSTALL_NAME}" STREQUAL "")
        message(FATAL_ERROR "Failed to extract install name from otool -D output for ${DYLIB_PATH}:\n${OTOOL_OUTPUT}")
    endif()
    set(${RESULT_VAR} "${INSTALL_NAME}" PARENT_SCOPE)
endfunction()

# Helper: Run install_name_tool with error checking
function(run_install_name_tool)
    execute_process(
        COMMAND install_name_tool ${ARGN}
        RESULT_VARIABLE RESULT
        ERROR_VARIABLE ERROR_OUTPUT
    )
    if(NOT RESULT EQUAL 0)
        message(FATAL_ERROR "install_name_tool failed: ${ERROR_OUTPUT}\nCommand: install_name_tool ${ARGN}")
    endif()
endfunction()

# Helper: Get dependency paths from a binary using otool -L
function(get_dependency_path BINARY_PATH SEARCH_PATTERN RESULT_VAR)
    execute_process(
        COMMAND otool -L "${BINARY_PATH}"
        OUTPUT_VARIABLE OTOOL_OUTPUT
        OUTPUT_STRIP_TRAILING_WHITESPACE
        RESULT_VARIABLE OTOOL_RESULT
    )
    if(NOT OTOOL_RESULT EQUAL 0)
        message(FATAL_ERROR "otool -L failed for ${BINARY_PATH}")
    endif()
    # Search for line containing the pattern
    string(REGEX MATCH "[^\n]*${SEARCH_PATTERN}[^\n]*" MATCH_LINE "${OTOOL_OUTPUT}")
    if(MATCH_LINE)
        # Extract path (first part before " (compatibility")
        string(REGEX MATCH "^\t?([^ ]+)" PATH_MATCH "${MATCH_LINE}")
        string(STRIP "${CMAKE_MATCH_1}" DEP_PATH)
        set(${RESULT_VAR} "${DEP_PATH}" PARENT_SCOPE)
    else()
        set(${RESULT_VAR} "" PARENT_SCOPE)
    endif()
endfunction()

message(STATUS "=== Fixing install names ===")
message(STATUS "Bundle: ${BUNDLE_DIR}")
message(STATUS "Executable: ${OUTPUT_NAME}")

set(EXECUTABLE "${BUNDLE_DIR}/Contents/MacOS/${OUTPUT_NAME}")
set(FRAMEWORKS_DIR "${BUNDLE_DIR}/Contents/Frameworks")
set(BUNDLED_LWS "${FRAMEWORKS_DIR}/${LWS_DYLIB_NAME}")
set(BUNDLED_SSL "${FRAMEWORKS_DIR}/${SSL_DYLIB_NAME}")
set(BUNDLED_CRYPTO "${FRAMEWORKS_DIR}/${CRYPTO_DYLIB_NAME}")

# Get original install names (IDs)
get_dylib_id("${LWS_DYLIB}" LWS_ORIGINAL_ID)
get_dylib_id("${SSL_DYLIB}" SSL_ORIGINAL_ID)
get_dylib_id("${CRYPTO_DYLIB}" CRYPTO_ORIGINAL_ID)

message(STATUS "Original IDs:")
message(STATUS "  libwebsockets: ${LWS_ORIGINAL_ID}")
message(STATUS "  libssl: ${SSL_ORIGINAL_ID}")
message(STATUS "  libcrypto: ${CRYPTO_ORIGINAL_ID}")

# Get dependency paths from original dylibs
# libwebsockets depends on libssl and libcrypto
get_dependency_path("${LWS_DYLIB}" "libssl" LWS_SSL_DEP)
get_dependency_path("${LWS_DYLIB}" "libcrypto" LWS_CRYPTO_DEP)

# libssl depends on libcrypto (often via Cellar path)
get_dependency_path("${SSL_DYLIB}" "libcrypto" SSL_CRYPTO_DEP)

message(STATUS "Detected dependencies:")
message(STATUS "  libwebsockets -> libssl: ${LWS_SSL_DEP}")
message(STATUS "  libwebsockets -> libcrypto: ${LWS_CRYPTO_DEP}")
message(STATUS "  libssl -> libcrypto: ${SSL_CRYPTO_DEP}")

# === Fix executable ===
message(STATUS "Fixing executable: ${EXECUTABLE}")

run_install_name_tool(-change
    "${LWS_ORIGINAL_ID}" "@loader_path/../Frameworks/${LWS_DYLIB_NAME}"
    "${EXECUTABLE}")

run_install_name_tool(-change
    "${SSL_ORIGINAL_ID}" "@loader_path/../Frameworks/${SSL_DYLIB_NAME}"
    "${EXECUTABLE}")

run_install_name_tool(-change
    "${CRYPTO_ORIGINAL_ID}" "@loader_path/../Frameworks/${CRYPTO_DYLIB_NAME}"
    "${EXECUTABLE}")

# === Fix libwebsockets ===
message(STATUS "Fixing: ${LWS_DYLIB_NAME}")

# Set new ID
run_install_name_tool(-id
    "@loader_path/../Frameworks/${LWS_DYLIB_NAME}"
    "${BUNDLED_LWS}")

# Fix libssl dependency
if(LWS_SSL_DEP)
    run_install_name_tool(-change
        "${LWS_SSL_DEP}" "@loader_path/${SSL_DYLIB_NAME}"
        "${BUNDLED_LWS}")
else()
    message(WARNING "libwebsockets does not appear to depend on libssl - this may indicate a detection problem")
endif()

# Fix libcrypto dependency
if(LWS_CRYPTO_DEP)
    run_install_name_tool(-change
        "${LWS_CRYPTO_DEP}" "@loader_path/${CRYPTO_DYLIB_NAME}"
        "${BUNDLED_LWS}")
else()
    message(WARNING "libwebsockets does not appear to depend on libcrypto - this may indicate a detection problem")
endif()

# === Fix libssl ===
message(STATUS "Fixing: ${SSL_DYLIB_NAME}")

# Set new ID
run_install_name_tool(-id
    "@loader_path/../Frameworks/${SSL_DYLIB_NAME}"
    "${BUNDLED_SSL}")

# Fix libcrypto dependency (path detected dynamically - often uses Cellar path)
if(SSL_CRYPTO_DEP)
    run_install_name_tool(-change
        "${SSL_CRYPTO_DEP}" "@loader_path/${CRYPTO_DYLIB_NAME}"
        "${BUNDLED_SSL}")
else()
    message(WARNING "libssl does not appear to depend on libcrypto - this may indicate a detection problem")
endif()

# === Fix libcrypto ===
message(STATUS "Fixing: ${CRYPTO_DYLIB_NAME}")

# Set new ID
run_install_name_tool(-id
    "@loader_path/../Frameworks/${CRYPTO_DYLIB_NAME}"
    "${BUNDLED_CRYPTO}")

message(STATUS "=== Install names fixed ===")

# === Verify results ===
message(STATUS "")
message(STATUS "=== Verification ===")

# Helper: Fail if a binary depends on anything outside the bundle, Max, or macOS.
# Allowed paths are listed instead of known Homebrew prefixes, because Homebrew
# can be installed anywhere.
function(verify_dependencies BINARY_PATH)
    get_filename_component(BINARY_NAME "${BINARY_PATH}" NAME)
    execute_process(
        COMMAND otool -L "${BINARY_PATH}"
        OUTPUT_VARIABLE DEPS
        RESULT_VARIABLE OTOOL_RESULT
    )
    if(NOT OTOOL_RESULT EQUAL 0)
        message(FATAL_ERROR "Verification failed: otool -L could not read ${BINARY_PATH}")
    endif()
    message(STATUS "${BINARY_NAME} dependencies:\n${DEPS}")

    # Dependency lines start with a tab; the header line does not
    string(REGEX MATCHALL "\t[^\n]+" DEP_LINES "${DEPS}")
    if(NOT DEP_LINES)
        message(FATAL_ERROR "Verification failed: no dependencies found in ${BINARY_PATH}")
    endif()
    foreach(DEP_LINE IN LISTS DEP_LINES)
        string(REGEX REPLACE "^\t(.*) \\(compatibility.*$" "\\1" DEP_PATH "${DEP_LINE}")
        if(DEP_PATH MATCHES "^@loader_path/")
            # Bundled: the file must exist in the bundle
            get_filename_component(BINARY_DIR "${BINARY_PATH}" DIRECTORY)
            string(REPLACE "@loader_path" "${BINARY_DIR}" RESOLVED_PATH "${DEP_PATH}")
            if(NOT EXISTS "${RESOLVED_PATH}")
                message(FATAL_ERROR
                    "Verification FAILED: ${BINARY_NAME} needs ${DEP_PATH}, which is not bundled")
            endif()
        elseif(NOT DEP_PATH MATCHES "^(@executable_path/|/usr/lib/|/System/)")
            message(FATAL_ERROR
                "Verification FAILED: ${BINARY_NAME} depends on ${DEP_PATH}, "
                "which does not exist on other Macs")
        endif()
    endforeach()
endfunction()

verify_dependencies("${EXECUTABLE}")
verify_dependencies("${BUNDLED_LWS}")
verify_dependencies("${BUNDLED_SSL}")
verify_dependencies("${BUNDLED_CRYPTO}")
