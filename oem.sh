#!/usr/bin/bash
clear
echo "You are about to install the OS in OEM mode. This will prepare the system for distribution to an end user, providing them with an account setup wizard. If you do not need this capability, please cancel and use the normal install method."
read -p "Install? | " userInput
if [ "$userInput" = yes ]; then
	echo "Welcome to the Bump OEM installation."
	echo "Steps:"
	echo "1. Installation Path"
	echo "2. User creation"
	echo "3. OEM configuration"
	echo "4. Epilogue"
	echo "5. Terminate"
	# 1. Installation path.
	echo "Start by inserting your installation path right here, make sure it exists. Do not set / as the installation path, because the installer will recursively remove the path and then recreate the path."
	read -p "Installation path > " path
	export BUMPPATH="$path"
	echo "The installation will take place at $BUMPPATH."
	# 2. User creation.
	echo "Create your user. Input your username here."
	read -p "Username > " usrname
	export BUMPUSRNAME="$usrname"
	echo "The first user on this system will be $BUMPUSRNAME."
	# 3. OEM configuration.
	echo "Arancia 3 will use OEM settings while configuring the target system."
	read -p "Batch > " oembatch
	export OEMBATCH="$oembatch"
	# This will be the confirm.
	echo "Do you want to continue with the installation?! This will make changes to YOUR DISK. DO NOT, AT ALL TIMES, CANCELL THE INSTALLATION, or else several data will be left. You will NOT be able to undo these changes. "
	read -p "Continue? | " confirm
	if [ "$confirm" = yes ]; then
	# Installation progress.
	echo "The installation process has begun. It may use sudo, so insert your password if requested."
	echo "Emptying $BUMPPATH.."
	sudo rm -rf $BUMPPATH
	sudo mkdir -p $BUMPPATH
	echo "Giving $USER owner permissions for early file writing.."
	sudo chown -R $USER:$USER $BUMPPATH
	echo "Copying source build directories.."
	# Classic Unix directories.
	sudo cp -r ./.kirk/. $BUMPPATH/.kirk
	sudo cp -r ./bin/. $BUMPPATH/bin
	sudo cp -r ./boot/. $BUMPPATH/boot
	sudo cp -r ./dev/. $BUMPPATH/dev
	sudo cp -r ./etc/. $BUMPPATH/etc
	sudo cp -r ./home/. $BUMPPATH/home
	sudo cp -r ./lib/. $BUMPPATH/lib
	sudo cp -r ./lib64/. $BUMPPATH/lib64
	sudo cp -r ./lost+found/. $BUMPPATH/lost+found
	sudo cp -r ./media/. $BUMPPATH/media
	sudo cp -r ./mnt/. $BUMPPATH/mnt
	sudo cp -r ./opt/. $BUMPPATH/opt
	sudo cp -r ./proc/. $BUMPPATH/proc
	sudo cp -r ./root/. $BUMPPATH/root
	sudo cp -r ./run/. $BUMPPATH/run
	sudo cp -r ./sbin/. $BUMPPATH/sbin
	sudo cp -r ./snap/. $BUMPPATH/snap
	sudo cp -r ./srv/. $BUMPPATH/srv
	sudo cp -r ./sys/. $BUMPPATH/sys
	sudo cp -r ./tmp/. $BUMPPATH/tmp
	sudo cp -r ./usr/. $BUMPPATH/usr
	sudo cp -r ./var/. $BUMPPATH/var
	sudo cp -r ./workspaces/. $BUMPPATH/workspaces
	# Separator.
	echo "Copying source build files.."
	sudo cp ./.dir.txt $BUMPPATH/.dir.txt
	sudo cp ./set.json $BUMPPATH/set.json
	sudo cp ./prompt.js $BUMPPATH/prompt.js
	sudo cp ./.hostname.json $BUMPPATH/.hostname.json
	sudo cp ./.version.json $BUMPPATH/.version.json
	sudo cp ./package.json $BUMPPATH/package.json
	sudo cp ./package-lock.json $BUMPPATH/package-lock.json
	sudo cp ./.sequence.js $BUMPPATH/.sequence.js
	echo "Copying boot files.."
	sudo cp ./apci $BUMPPATH/apci
	sudo cp ./.bootcode.js $BUMPPATH/.bootcode.js
	sudo cp ./.boot.js $BUMPPATH/.boot.js
	sudo cp ./.bootcode.sh $BUMPPATH/.bootcode.sh
	echo "Removing base user.. and creating user $BUMPUSRNAME.."
	sudo mv $BUMPPATH/home/bump $BUMPPATH/home/$BUMPUSRNAME
	sudo rm -rf $BUMPPATH/usr/local/.users-database/.bump.txt
	echo "Creating essential directories for user $BUMPUSRNAME.."
	sudo mkdir -p $BUMPPATH/home/$BUMPUSRNAME/Desktop
	echo "Copying user $BUMPUSRNAME from /home to /workspaces.."
	sudo cp -r $BUMPPATH/home/$BUMPUSRNAME $BUMPPATH/workspaces/$BUMPUSRNAME
	echo "Testing root instances.."
	$BUMPPATH/root/.usrexec.js
	echo "Giving $USER owner permissions for early file writing.."
	sudo chown -R $USER:$USER $BUMPPATH
	echo "Writing files.."
	sudo echo "You are operating on the Bump session." > $BUMPPATH/.dir.txt
        sudo echo "{\"name\":\"$BUMPUSRNAME\",\"default\":0,\"timeout\":0}" > $BUMPPATH/home/$BUMPUSRNAME/.profile.json
	echo "Installing Kirk on /home/$BUMPUSRNAME for $BUMPUSRNAME platform."
	echo '{"kirk":1,"host":"bump","kirkpath":"$BUMP/.kirk"}' > $BUMPPATH/home/$BUMPUSRNAME/prone.json
	echo "Writing OEM files.."
	sudo echo $OEMBATCH > $BUMPPATH/.oem.txt
	echo "Giving $USER owner permissions."
	sudo chown -R $USER:$USER $BUMPPATH
	echo "All done!"
	else
		echo "Process cancelled."
	fi
else
	echo "Process cancelled."
fi
