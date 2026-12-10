# Arancia 3 Bump
A Lightweight, optional, and useful OS that  **embeds** in your **Linux distribution** or **WSL.**

> NOTE: Bump is built for **WSL** and **Native Linux systems,** this does not work on macOS, Windows, or others.

## Requirements
These are the requirements for running Bump:
- You must have the **Nodejs** and **npm** packages installed, you can install Nodejs with `sudo apt install nodejs`, and npm with `sudo apt install npm`.
- You must have a **Linux** system or **WSL,** this does not work on Windows, even if you have Nodejs installed on Windows.

## How to install WSL
If you have Windows, then you probably want to install **WSL.**
Run this command rigt here (use the classic cmd):
```cmd
wsl --install
```
For installing, for examble Ubuntu on WSL, you can run:
```cmd
wsl --install -d Ubuntu
```
Now you can proceed with the Bump installation progress.

## How to install Bump
There are two ways to install **Bump:** the **OEM** install, or the **traditional** install method.

#### OEM install
Run this command right here:
```sh
./oem.sh
```
Now follow the instructions on-screen and install Bump in OEM mode. When you enter Bump for the first time, you can prepare everything that may be useful for the end-user, then you may finish the OEM preparation, providing the end-user with an account setup wizard (this is under development).

#### Traditional install method
Run this command right here:
```sh
./install.sh
```
Now follow the instructions on-screen and install Bump.

## Booting up Bump
After installing Bump, you can add those lines right here on your .bashrc:
```sh
export BUMP=/replace-this-path-with-your-bump-installation-path
export PATH="$PATH:$BUMP" 
```
At this point you can boot up Bump every single time you want, you can do it everywhere.