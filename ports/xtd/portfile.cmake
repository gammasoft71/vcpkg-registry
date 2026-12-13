vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO gammasoft71/xtd
    REF "v${VERSION}"
    # SAJ512 is provided by the following command : ` curl -sL https://github.com/gammasoft71/xtd/archive/refs/tags/v0.1.3-beta.tar.gz | shasum -a 512`
    SHA512 "3803c57d14baf6b9c2bab93471157c6ac632a598ccc48da45017ea012e4c37ed157cb5592bf2eda22dc530da57182f292693d8808cfa5d08549ac44dbbf7bed4"
    HEAD_REF master
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
)

vcpkg_cmake_install()

vcpkg_copy_tools(TOOL_NAMES guidgen guidgen-gui sleepfor xtdc xtdc-gui AUTO_CLEAN)

vcpkg_cmake_config_fixup(CONFIG_PATH cmake)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include" "${CURRENT_PACKAGES_DIR}/debug/share")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE.md")