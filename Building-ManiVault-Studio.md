This tutorial is about building ManiVault Studio from code. If you are interested in installing the software using the installer, please refer to [Installing ManiVault](https://www.manivault.studio/tutorials/installing-manivault/).

# Locally Build ManiVault

Note: Both code and setup instructions might still reference HDPS, the development name of ManiVault

## Requirements
* Git (https://git-scm.com/)
* CMake 3.17+ (https://cmake.org/)
* Qt 6.3.1+ (https://www.qt.io/download), additional libraries: Qt WebEngine, Qt WebChannel, Qt Positioning and the Qt5 Compatibility Module
* Zlib 1.2.8+ (https://www.zlib.net/)
* A C++17 compatible compiler
    * For Windows: Visual Studio 2019 or 2022 (https://visualstudio.microsoft.com/downloads/)

## Setting up
The first step is to pull the repository from GitHub. You can do this in any way you like, but here are two possible ways:

`git clone --recurse-submodule git@github.com:ManiVaultStudio/core.git`

OR

1. Create a local folder for the project on your computer
2. Go into the folder and open GitBash or a terminal with git enabled
3. Execute the command `git init` to initialize the Git repository
4. Execute the command `git remote add origin git@github.com:ManiVaultStudio/core.git` to link your local repository to the remote GitHub one.
5. Fetch all branches from the repository using `git fetch -a`
5. Now you can pull in the source files from the `master` branch by executing `git pull origin master`
6. If you get a permission denied message on the last step be sure that you have an SSH-key pair and have added the public one to your GitHub account. See: https://help.github.com/en/github/authenticating-to-github/connecting-to-github-with-ssh
7. Initialize submodules by running the following GIT command: `git submodule update --init --recursive`

## Install location
Building the plugin system library requires setting an installation path where you would like the executable and library to be installed to.
This can be done via an environment variable `HDPS_INSTALL_DIR` or cmake variable `INSTALL_DIR` pointing to the install directory 

### Setting system wide install location
It can be useful to set an environment variable `HDPS_INSTALL_DIR` that will automatically be used by the core and all plugins (that implement its usage). If you manually set the cmake variable `INSTALL_DIR` during configuration, you can skip this step.

**On windows:**
Press WindowsKey + Break to open the System window, and click on "Advanced system settings"
Click on "Environment variables" in the Advanced tab.
Add a new user variable by pressing the "New" button at the top.
Fill in `HDPS_INSTALL_DIR` for the Variable name and the path to the directory in the Variable value and press OK.
Press OK in all windows.

**On linux:**
In terminal enter: `sudo -H gedit /etc/environment`
Add a line into this file saying `HDPS_INSTALL_DIR="path/to/your/ManiVault/folder"`
Save, log out from the current user and log in again to have the changes take effect.

**On mac:**
In a terminal enter: `nano .bash_profile`
Move to the end of the file and add `export HDPS_INSTALL_DIR="path/to/your/ManiVault/folder"`
Press `Ctrl+X` to exit, `Y` for saving the buffer, and restart the terminal.

## Project configuration

### Windows-specific
To fully set up Qt:
- Add a `QT_DIR` environment variable to your Qt install path (e.g. `C:\Qt\6.3.2\msvc2019_64\`) so that CMake can link ManiVault to Qt for a successful build.
- Add the location of the installed Qt libraries (e.g. `C:\Qt\6.3.2\msvc2019_64\bin`) to the user or system path variable so that the installed .exe might find these runtime libraries when you start it.

### CMake GUI
1. Launch CMake (available here: https://cmake.org/)
2. In the source code field browse to the local folder from the last section (which contains CMakeLists.txt).
3. In the build field copy the source code field but append `/Build` at the end. This will put all files necessary for building in the `Build` folder (it will create it if it doesn't exist).
4. Define a `ZLIB_ROOT` variable pointing to the Zlib installation.
5. Press `Configure` and select the generator for your IDE of choice with the platform of `x64`. Press Finish to configure the project.
6. A lot of red paths should now appear. Check that the ones pointing to Qt directories seem correct and then press `Generate` to generate the solution for your given IDE.
7. Press `Open Project` to launch the IDE and the project.

## Compilation

### Windows
1. At the top of Visual Studio set the build mode (where it says `Debug`) to `Release`.
2. Right click the solution and press `Build Solution`, if this does not produce errors, continue to the next step.
3. Right click the project `HDPS` in the Solution Explorer and select Set as StartUp Project.
4. If all is well the build should succeed and if you run the project with Ctrl+F5 it will launch `HDPS.exe`.

<!-- The runtime path is set automatically in cmake
   4. Right click the project again and select Properties.
   4.5. In the Configuration Properties -> Debugging set the `Command` to `HDPS.exe`. Set the `Working Directory` to `$(HDPS_INSTALL_DIR)/Release`.  
   5. Press Apply and OK and right click the project in the Solution Explorer and press Build.
-->

### Linux | Mac
This depends on your IDE / compiler. Follow their instructions for compiling source code.

#### Ubuntu 23.04
Tried using gcc 12.2.0 and cmake 3.26.4. 
First install dependencies (building infrastructure (gcc, cmake), Qt packages, zlib):
```
apt install build-essential cmake libgl1-mesa-dev qt6-base-dev qt6-base-private-dev qt6-webengine-dev qt6-5compat-dev zlib1g libxkbcommon-dev libtbb-dev
```
Then build:
```
mkdir build
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release -G "Unix Makefiles"
cmake --build build --config Release
```
Depending on your memory constraints, you can always append `-j N` with e.g. N=4 as the number of parallel build jobs to the last command or use another generator like e.g. `-G "Ninja"`.

There are additional dependencies for running:
```
apt install qt6-wayland qt6-svg-dev 
```

## Notes
After first time compiling on macOS it might be necessary to manually moc the MainWindow.ui file:

`uic MainWindow.ui -o ui_MainWindow.h`  
`mv ui_MainWindow.h ../Build/`

ManiVaultStudio might not run properly on integrated/old graphics hardware (in some cases the application crashes). The solution is to run on high-performance (recent) graphics hardware. The link below demontrates how to do this:
https://pureinfotech.com/set-gpu-app-windows-10/
