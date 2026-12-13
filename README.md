# vcpkg-registry

This project provides the files needed to install [gammasoft71](https://github.com/gammasoft71) projects with [vcpkg](https://vcpkg.io/).

> [!IMPORTANT]
> You need to install [vcpkg](https://vcpkg.io/) on your OS before installing any [gammasoft71](https://github.com/gammasoft71) project.

## xtd

To install [xtd](https://github.com/gammasoft71/xtd) v0.1.3-beta execute the following commands.

 ### On Windows
 
 ```shell
 cd %USERPROFILE%
 mkdir Projects && cd Projects
 git clone https://github.com/gammasoft71/vcpkg-registry.git vcpkg-registry
 git pull
 cd %VCPKG_ROOT%
 git pull
 vcpkg install xtd --overlay-ports=%USERPROFILE%\Projects\vcpkg-registry\ports
 ```
 
### On Linux or macOS
  
```shell
cd $HOME
mkdir Projects && cd Projects
git clone https://github.com/gammasoft71/vcpkg-registry.git vcpkg-registry
git pull
cd $VCPKG_ROOT
 git pull
vcpkg install xtd --overlay-ports=$HOME/Projects/vcpkg-registry/ports
```
