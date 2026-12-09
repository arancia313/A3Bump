#!/usr/bin/bash
clear
read -p "Install? | " userInput
if [ "$userInput" = yes ]; then
	echo "Welcome to the Bump installation."
	echo "Steps:"
	echo "1. Installation Path"
	echo "2. User creation"
	echo "3. Epilogue"
	echo "4. Terminate"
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
	# This will be the confirm.
	echo "The Bump installation is about to make changes to your disk. DO NOT, AT ANY TIMES, CANCELL THE INSTALLATION, OR ELSE SEVERAL DATA WILL BE LEFT. You will NOT be able to undo these changes."
	read -p "Continue? | " confirm
	if [ "$confirm" = yes ]; then
	# Installation progress.
	echo "The installation process has begun. It may use sudo, so insert your password if requested."
	echo "Emptying $BUMPPATH.."
	sudo rm -rf $BUMPPATH
	sudo mkdir -p $BUMPPATH
	sudo chown -R $USER:$USER $BUMPPATH
	echo "Copying source build directories.."
	sudo cp -r ./bump/.kirk $BUMPPATH/.kirk
	sudo cp -r ./bump/usr $BUMPPATH/usr
	sudo cp -r ./bump/root $BUMPPATH/root
	sudo cp -r ./bump/lib.usr-is-merged $BUMPPATH/lib.usr-is-merged
	sudo cp -r ./bump/etc $BUMPPATH/etc
	sudo cp -r ./bump/home $BUMPPATH/home
	echo "Copying source build files.."
	sudo cp ./prompt.js $BUMPPATH/prompt.js
	sudo cp ./.hostname.json $BUMPPATH/.hostname.json
	sudo cp ./.sequence.js $BUMPPATH/.sequence.js
	echo "Copying boot files.."
	sudo cp ./apci $BUMPPATH/apci
	sudo cp ./.bootcode.js $BUMPPATH/.bootcode.js
	echo "Removing base user.."
	sudo rm -rf $BUMPPATH/home/bump
	echo "Creating user $BUMPUSRNAME.."
	sudo mkdir -p $BUMPPATH/home/$BUMPUSRNAME
	sudo cp -r $BUMPPATH/etc/skel/. /$BUMPPATH/home/$BUMPUSRNAME/.
	sudo mkdir -p $BUMPPATH/home/$BUMPUSRNAME/Desktop
	echo "Testing root instances.."
	$BUMPPATH/root/.usrexec.js
	echo "Giving $USER owner permissions."
	sudo chown -R $USER:$USER $BUMPPATH
	echo "All done!"
	else
		echo "Process cancelled."
	fi
else
	echo "Process cancelled."
fi
