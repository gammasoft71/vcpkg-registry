# vcpkg-registry

This project provides the files needed to install [gammasoft71](https://github.com/gammasoft71) projects with [vcpkg](https://vcpkg.io/).

> [!IMPORTANT]
> You need to install [vcpkg](https://vcpkg.io/) on your OS before installing any [gammasoft71](https://github.com/gammasoft71) project.

## xtd

[xtd](https://github.com/gammasoft71/xtd) (pronounced "extend") is a modern C++20 framework for creating console (CLI), forms (GUI) and unit test (xUnit) multiplatform applications and libraries.

### Install

To install [xtd](https://github.com/gammasoft71/xtd) v0.1.3-beta run the following commands.

#### On Windows
 
 ```shell
cd %USERPROFILE%
mkdir Projects
cd Projects
git clone https://github.com/gammasoft71/vcpkg-registry.git vcpkg-registry
git pull
cd %VCPKG_ROOT%
git pull
vcpkg install xtd --overlay-ports=%USERPROFILE%\Projects\vcpkg-registry\ports
 ```

#### On Linux or macOS
  
```shell
cd $HOME
mkdir Projects
cd Projects
git clone https://github.com/gammasoft71/vcpkg-registry.git vcpkg-registry
git pull
cd $VCPKG_ROOT
git pull
vcpkg install xtd --overlay-ports=$HOME/Projects/vcpkg-registry/ports
```

### Test

To test the [xtd](https://github.com/gammasoft71/xtd) v0.1.3-beta installation with [vcpkg](https://vcpkg.io/), run the following commands.

#### On Windows
 
```shell
set CMAKE_TOOLCHAIN_FILE=%VCPKG_ROOT%\scripts\buildsystems\vcpkg.cmake
cd %USERPROFILE%
mkdir Projects
cd Projects
%VCPKG_ROOT%\packages\xtd_%VCPKG_DEFAULT_TRIPLET%\tools\xtd\xtdc.exe new gui xtd_gui_app
%VCPKG_ROOT%\packages\xtd_%VCPKG_DEFAULT_TRIPLET%\tools\xtd\xtdc.exe run xtd_gui_app
```

#### On Linux or macOS
  
```shell
export CMAKE_TOOLCHAIN_FILE=$VCPKG_ROOT/scripts/buildsystems/vcpkg.cmake
cd $HOME
mkdir Projects
cd Projects
$VCPKG_ROOT/packages/xtd_$VCPKG_DEFAULT_TRIPLET/tools/xtd\/tdc new gui xtd_gui_app
$VCPKG_ROOT/packages\xtd_$VCPKG_DEFAULT_TRIPLET/tools/xtd/xtdc run xtd_gui_app
```
