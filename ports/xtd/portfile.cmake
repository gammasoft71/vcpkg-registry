vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO gammasoft71/xtd
    REF "v${VERSION}"
    SHA512 "58a7127670111f8506e66eb48deb79e7a3bb8886812ca9f57bab8ffc0bd21ec7757296571cb2d008e0dea1ea9f6cf4b1dd9acb225f637412643e1f234d2c1b16"
    HEAD_REF master
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
)

vcpkg_cmake_install()

vcpkg_cmake_config_fixup(CONFIG_PATH lib/cmake/xtd)

vcpkg_copy_tools(TOOL_NAMES xtdc xtdc-gui guidgen AUTO_CLEAN)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include" "${CURRENT_PACKAGES_DIR}/debug/share")

vcpkg_install_copyright(FILE_PATH "${SOURCE_PATH}/LICENSE.md")
