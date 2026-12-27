#!/usr/bin/bash
read -p "Login: " login
export LOGIN="$login"
if [ $LOGIN = root ]; then
# Execute scripts for root user.
  chmod 777 ./root/
  node ./root/.usrexec.js
  source ./root/.bashrc
# Separator.
while true; do
read -p "$LOGIN@$HOSTNAME:# " userInput
chmod 777 ./usr/bin/bash/.
  if [ "$userInput" = echo ]; then
    ./bin/bash/$userInput
  fi
  if [ "$userInput" = clear ]; then
    clear
  fi
  if [ "$userInput" = settings ]; then
    nano ./set.json
  fi
  if [ "$userInput" = whoami ]; then
    ./bin/bash/$userInput
  fi
  if [ "$userInput" = nano ]; then
    nano
  fi
  if [ "$userInput" = a3n-test ]; then
    ./bin/sh/a3n-test
  fi
  if [ "$userInput" = kirk-install ]; then
    bash ./usr/bin/bash/kirk-install.sh
  fi
  if [ "$userInput" = update-kirk ]; then
    bash ./usr/bin/bash/kirk-mkconfig.sh 
  fi
  if [ "$userInput" = adduser ]; then
    read -p "What would you like to call this user?! > " nameuser
    read -p "Choose an user ID > " usrid
    mkdir -p $BUMP/home/$nameuser
    cp -r $BUMP/etc/skel/. $BUMP/home/$nameuser
    echo "{\"name\":\"$nameuser\",\"default\":0,\"timeout\":0}" > $BUMP/home/$nameuser/.profile.json
    echo "name: $nameuser, id: $usrid, group: $nameuser" > $BUMP/usr/local/.users-database/.$nameuser.txt
    echo "Created user $nameuser."
  fi
  if [ "$userInput" = sck ]; then
    cat $BUMP/.dir.txt
  fi
  if [ "$userInput" = restart ]; then 
    bash ./.bootcode.sh
  fi
  if [ "$userInput" = install-release ]; then
    exec ./usr/bin/bash/installRELEASE.sh
  fi
  if [ "$userInput" = exit ]; then 
    echo "Exiting.."
    break
  fi
done
else
node ./home/$LOGIN/.usrexec.js
while true; do
  read -p "$LOGIN@$HOSTNAME:$ " userInput
  if [ "$userInput" = clear ]; then
    clear
  fi
  if [ "$userInput" = settings ]; then
    cd ./usr/bin/bash
    nano $BUMP/set.json
    cd $BUMP
  fi
  if [ "$userInput" = echo ]; then
    ./bin/bash/$userInput
  fi
  if [ "$userInput" = nano ]; then
    nano
  fi
  if [ "$userInput" = whoami ]; then
    ./bin/bash/$userInput
  fi
  if [ "$userInput" = a3n-test ]; then
    ./bin/sh/a3n-test
  fi
  if [ "$userInput" = sck ]; then
    cat $BUMP/.dir.txt
  fi
  if [ "$userInput" = restart ]; then 
    bash ./.bootcode.sh
  fi
  if [ "$userInput" = exit ]; then 
    echo "Exiting.."
    break
  fi
done
fi
