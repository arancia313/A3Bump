#!/usr/bin/bash
clear
read -p "Install? | " userInput
if [ "$userInput" = "yes" ]; then
# Using cat instead of the nasty echo thing.
cat << steps
Welcome to the Bump installation.
Steps:
1. Installation Path
2. User creation
3. Epilogue
4. Terminate
steps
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
	read -p "$BUMPUSRNAME user id > " usrid
	export USRID="$usrid"
	echo "User ID: $USRID."
	# This will be the confirm.
	echo "Do you want to continue with the installation?! This will make changes to YOUR DISK. DO NOT, AT ALL TIMES, CANCELL THE INSTALLATION, or else several data will be left. You will NOT be able to undo these changes. "
	echo "This will also install some required packages in order for A3Bump to work properly."
	# EPILOGUE
	cat <<- epilogue
	----------------------------------------------
	epilogue:
	The installation will take place at $BUMPPATH.
	The first user will be $BUMPUSRNAME.
	----------------------------------------------
	epilogue
	read -p "Continue? | " confirm
	if [ "$confirm" = "yes" ]; then
	# Installation progress.
	echo "The installation process has begun. It may use sudo, so insert your password if requested."
	echo "Installing required packages.."
	# Separator. We're going to install packages to your system, be prepared.
	sudo apt install \
		pulseaudio-utils \
		nodejs \
		npm
	# Separator.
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
	echo "Copying boot files.."
	sudo cp ./apci $BUMPPATH/apci
	echo "Removing base user.. and creating user $BUMPUSRNAME.."
	sudo mv $BUMPPATH/home/bump $BUMPPATH/home/$BUMPUSRNAME
	sudo rm -rf $BUMPPATH/usr/local/.users-database/.bump.txt
	echo "Creating essential directories for user $BUMPUSRNAME.."
	sudo mkdir -p $BUMPPATH/home/$BUMPUSRNAME/Desktop
	sudo mkdir -p $BUMPPATH/home/$BUMPUSRNAME/Downloads
	sudo mkdir -p $BUMPPATH/home/$BUMPUSRNAME/Documents
	sudo mkdir -p $BUMPPATH/home/$BUMPUSRNAME/Public
	echo "Copying user $BUMPUSRNAME from /home to /workspaces.."
	sudo cp -r $BUMPPATH/home/$BUMPUSRNAME $BUMPPATH/workspaces/$BUMPUSRNAME
	echo "Testing root instances.."
	$BUMPPATH/root/.usrexec.js
	echo "Giving $USER owner permissions."
	sudo chown -R $USER:$USER $BUMPPATH
	echo "Writing files.."
	sudo echo "You are operating on the Bump session." > $BUMPPATH/.dir.txt
	sudo echo "{\"name\":\"$BUMPUSRNAME\",\"default\":0,\"timeout\":0}" > $BUMPPATH/home/$BUMPUSRNAME/.profile.json
	echo "name: $BUMPUSRNAME, id: $USRID, group: $BUMPUSRNAME" > $BUMPPATH/usr/local/.users-database/.$BUMPUSRNAME.txt
	echo "" >> $BUMPPATH/usr/local/.users-database/.$BUMPUSRNAME.txt
	echo "Installing Kirk on /home/$BUMPUSRNAME for $BUMPUSRNAME platform."
	echo '{"kirk":1,"host":"bump","kirkpath":"$BUMP/.kirk"}' > $BUMPPATH/home/$BUMPUSRNAME/.prone.json
	echo "All done!"
	echo "Try out the Bump start on $BUMPPATH?"
	read -p "Try out?! | " confirmthing
	if [ "$confirmthing" = "yes" ]; then
		$BUMPPATH/boot/.bootcode.js
	else
		echo "The installer will not test the boot."
	fi
	echo "Terminated."
	else
		echo "Process cancelled."
	fi
else
	echo "Process cancelled."
fi
