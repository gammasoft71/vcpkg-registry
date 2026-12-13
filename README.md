# vcpkg-registry

This project provides the files needed to install [gammasoft71](https://github.com) projects with [vcpkg](https://vcpkg.io).

> [!IMPORTANT]
> You need to install [vcpkg](https://vcpkg.io) on your OS before installing any [gammasoft71](https://github.com) project.

## xtd

[xtd](https://github.com) (pronounced "extend") is a modern C++20 framework for creating console (CLI), forms (GUI) and unit test (xUnit) multiplatform applications and libraries.

### Install (Manifest Mode - Recommended)

Add this registry to your project's `vcpkg-configuration.json` file:

```json
{
  "default-registry": {
    "kind": "git",
    "baseline": "<VCPKG_COMMIT_SHA>",
    "repository": "https://github.com"
  },
  "registries": [
    {
      "kind": "git",
      "repository": "https://github.com",
      "baseline": "<REGISTRY_COMMIT_SHA>",
      "packages": [
        "xtd"
      ]
    }
  ]
}
```

Then add `"xtd"` to your `vcpkg.json` dependencies.

### Install (Classic Mode via Overlay)

#### On Windows

```shell
cd %USERPROFILE%
if not exist Projects mkdir Projects
cd Projects
git clone https://github.com
cd %VCPKG_ROOT%
git pull
vcpkg install xtd --overlay-ports=%USERPROFILE%\Projects\vcpkg-registry\ports
```

#### On Linux or macOS

```shell
mkdir -p \$HOME/Projects
cd \$HOME/Projects
git clone https://github.com
cd \$VCPKG_ROOT
git pull
vcpkg install xtd --overlay-ports=\$HOME/Projects/vcpkg-registry/ports
```

### Test

To test the [xtd](https://github.com) v0.1.3-beta installation with [vcpkg](https://vcpkg.io), run the following commands.

#### On Windows

```shell
set CMAKE_TOOLCHAIN_FILE=%VCPKG_ROOT%\scripts\buildsystems\vcpkg.cmake
cd %USERPROFILE%\Projects
%VCPKG_ROOT%\installed\x64-windows\tools\xtd\xtdc.exe new gui xtd_gui_app
%VCPKG_ROOT%\installed\x64-windows\tools\xtd\xtdc.exe run xtd_gui_app
```
*(Replace `x64-windows` with your target triplet, such as `arm64-windows` if applicable).*

#### On Linux or macOS

```shell
export CMAKE_TOOLCHAIN_FILE=$VCPKG_ROOT/scripts/buildsystems/vcpkg.cmake
cd \$HOME/Projects
$VCPKG_ROOT/installed/x64-linux/tools/xtd/xtdc new gui xtd_gui_app\
$VCPKG_ROOT/installed/x64-linux/tools/xtd/xtdc run xtd_gui_app
```
*(Replace `x64-linux` with your target triplet, such as `x64-osx` or `arm64-osx` on macOS).*
