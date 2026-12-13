# Update xtd version

Follow the above update when the xtd version change.

* ports/xtd/vcpkg.json

For example for xtd `v0.1.3-beta` version, update the `version-string` to look-like :

```json
{
  "name": "xtd",
  "version-string": "0.1.3-beta",
  "description": "Modern C++20/23 framework to create CLI, GUI and xUnit applications",
  "homepage": "https://gammasoft71.github.io/xtd",
  "license": "MIT",
  "dependencies": [
    "wxwidgets",
    {
      "name": "vcpkg-cmake",
      "host": true
    },
    {
      "name": "vcpkg-cmake-config",
      "host": true
    }
  ]
}
```

* ports/xtd/profile.cmake

For example for xtd `v0.1.3-beta` version, the `SAJ512` is provided by the following command : 

```shell
curl -sL https://github.com/gammasoft71/xtd/archive/refs/tags/v0.1.3-beta.tar.gz | shasum -a 512
 ```

copy the value generated in the `ports/xtd/profile.cmake ` to look-like :

```cmake
vcpkg_from_github(
  OUT_SOURCE_PATH SOURCE_PATH
  REPO gammasoft71/xtd
  REF "v${VERSION}"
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
```

* versions/baseline.json

For example for xtd `v0.1.3-beta` version, update the `baseline ` to look-like :

```json
{
  "default": {
    "xtd": {
      "baseline": "0.1.3-beta",
      "port-version": 0
    }
  }
}
```

* versions/X-/xtd.json

For example for xtd `v0.1.3-beta` version, update the `version-string ` and  `git-tree` to look-like :

```json
{
  "versions": [
    {
      "git-tree": "<GIT-TREE VALUE>",
      "version-string": "0.1.3-beta",
      "port-version": 0
    }
  ]
}
```

Adds and commits the vcpkg-registry project to GitHub with the command

```shell
git add --all
git commit -m  "Update xtd version database"
```

Gets the `git-tree value`with the following command :

```shell
git rev-parse HEAD:ports/xtd
```

Replace `<GIT-TREE VALUE>` by the result  and update the  `git-tree` to look-like :

```json
{
  "versions": [
    {
      "git-tree": "d73540a703e06a5d04e3ef14197198c783fe6686",
      "version-string": "0.1.3-beta",
      "port-version": 0
    }
  ]
}
```

Adds and commits the vcpkg-registry project to GitHub with the command

```shell
git add --all
git commit -m  "Update xtd version database"
```
