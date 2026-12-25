# Arancia 3 Bump
A Lightweight, optional, and useful OS that  **embeds** in your **Linux distribution** or **WSL.**

> NOTE: Bump is built for **WSL** and **Native Linux systems,** this does not work on macOS (It works with Windows).

## Requirements
These are the requirements for running Bump:
- You must have the **Nodejs** and **npm** packages installed, you can install Nodejs with `sudo apt install nodejs`, and npm with `sudo apt install npm`.
- You must have a **Linux** system or **WSL,** this does work on Windows, and even on older versions, like Windows 7. BUUUT, Linux is reccomended for doing Linux-based stuff (kirk-install and others), so expect some problems.

## Important things to keep in mind
- On the bootcode, there's: `export BUMP='./'`. This parameter is a failsafe for setting up your Bump directory to ./. By executing `apci` on the terminal, you need to execute it on the root of the bump path where the bump files and the `/usr`, `/workspaces` and other directories are included, do NOT be in any other path or in the real linux `/`, otherwise Bump can't find its files. 
- Bump is tested to run with WINDOWS 7, with the `NODE_SKIP_PLATFORM_CHECK` variable set to 1. You could bring an entire Linux-based distribution to install it on the Windows partition, but it may be difficult to install Bump with Windows (it uses `sudo`.)
## How to install WSL
If you have Windows, then you probably want to install **WSL.**
Run this command right here (use the classic cmd):
```cmd
wsl --install
```
For installing, for example Ubuntu on WSL, you can run:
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
Before doing this step, read the "Important things to keep in mind" section.
Go on your Bump installation path with `cd` and execute:
```sh
./apci
```
There will be a confirm on the prompt. Type strictly `yes` on the prompt, and `apci` will start the bootcode, wich will boot the kernel (`kirk`) and Bump.

## Bump's behaviour
### What happens when you boot up Bump?
When you boot up Bump, it will type a bunch of logs on the prompt:

`Logs captured from my prompt`

```text
Want to boot Bump? | yes
Set the BUMP Target to ./.
Starting bootcode.
------------------
Reached kirk-start target: Kirk Start.
Started Bump with kirk value: 1111
Arancia 3 Kirk, version 1.00.
kirk: Proceeding.
Boot is true.
-
Loading initial RAMDISK.
RAMDISK is charged to 100.
Hostname set to <bump>.
Initializing root instances.
root, Welcome to Arancia 3 Bump.
Starting...
Confirmed Hostname <bump>.
Confirmed firmware 1.00.
Currently running on Kirk kernel.
Initiating /.
Started /bin service.
Started /boot service.
Started /dev service.
Started /etc service.
Started /home service.
Started /lib service.
Started /lib64 service.
Started LOST AND FOUND service.
Started /media service.
Started /mnt service.
Started /opt service.
Started /proc service.
Started /root service.
Started /run service.
Started /sbin service.
Started /snap service.
Started /srv service.
Started /sys service.
Started /tmp service.
Started /usr service.
Started /var service.
Started /workspaces service.
-
Login: bump  
bump, Welcome to Arancia 3 Bump.
bump@bump:$ 
```

**NOTE:**  The `bump@bump:$` prompt has a fake hostname that Bump uses. The prompt, instead of showing `bump@bump:$`, it will show `bump@YOURHOSTNAME:$`. It shows `bump` + `@` + `$HOSTNAME`. The `$HOSTNAME` variable is your machine's hostname, so the prompt will show your user, plus the `@`, plus your actual machine's hostname.