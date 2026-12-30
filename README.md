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
- It is dangerous to run `chmod 000 -R .` on the Bump installation, this will block all access to the distribution, rendering it a brick.
- It it dangerous to run `rm -rf --no-preserve-root $BUMP`. This will delete the Bump installation, including all drives mounted in it.
- You can use `./isolinux --install-packages` to install the required packages. Otherwise, if you install Bump directly, the installer will install them automatically.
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
There will be a confirm on the prompt. Type strictly `yes` on the prompt, and `apci` will start the bootcode, which will boot the kernel (`kirk`) and Bump.

>NOTE: There's now a thing called ISOLINUX. If you want to try Bump, you can use either `./apci` or `./isolinux --apci`. Using ISOLINUX is the **faster method,** because **you no longer need** to execute files manually, but you have options to boot them on a single bootfile (`./isolinux`). `./isolinux --apci` for booting Bump, `./isolinux --install` to install Bump without booting, or `./isolinux --oem-install` for installing in OEM Mode.

If you want to execute Bump with ISOLINUX, run:
```sh
./isolinux --apci
```


## Bump's behaviour
### What happens when you boot up Bump?
When you boot up Bump, it will log a bunch of CLI-based text.
**NOTE:**  The `bump@bump:$` prompt has a fake hostname that Bump uses. The prompt, instead of showing `bump@bump:$`, it will show `bump@YOURHOSTNAME:$`. It shows `bump` + `@` + `$HOSTNAME`. The `$HOSTNAME` variable is your host machine's hostname, so the prompt will show your user, plus the `@`, plus your actual host machine's hostname.

## Shells
There are two shell modes. if:
```sh
export BASHMODE=1
```
Then, Bump will start a shell on **simple mode.** Instead, if:
```sh
export BASHMODE=0
```
Then, Bump will start a shell on **regular mode.**

> **Regular mode** gives you many commands, it's easy to use and has root access. On the other hand, **simple mode** does not have root access and **only has essential commands.**

You can add this variable to your `.bashrc`. If you don't have it assigned, you need to assign it **at least by hand on the terminal**, or else Bump can't initialize the shell and will give you `unary operator expected` or other errors.

## Users
You can add as many users as you want, by executing `./apci`, executing the terminal on normal mode, logging in as `root` and executing `adduser`. 

>You can even log in with nonexistent users, node will give you an error `MODULE_NOT_FOUND`, but the shell runs anyway, bypassing node. Some **disadvantages** about this: the nonexistent user will have no data, will be unable to have a home directory and will be blocked from doing some operations. 

If you login as a normal user, your shell will be `$`. If you login as root, your shell will be `#`.