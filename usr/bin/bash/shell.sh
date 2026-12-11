#!/usr/bin/bash
read -p "Login: " login
export LOGIN="$login"
if [ $LOGIN = root ]; then
./root/.usrexec.js
while true; do
read -p "$LOGIN@BUMP-SERVICE:# " userInput
chmod 777 ./usr/bin/bash/.
  if [ "$userInput" = clear ]; then
    clear
  fi
  if [ "$userInput" = settings ]; then
    cd ./usr/bin/bash
    nano ../../../set.json
    cd ../../..
  fi
  if [ "$userInput" = nano ]; then
    nano
  fi
  if [ "$userInput" = kirk-install ]; then
    bash ./usr/bin/bash/kirk-install.sh
  fi
  if [ "$userInput" = update-kirk ]; then
    bash ./usr/bin/bash/kirk-mkconfig.sh 
  fi
  if [ "$userInput" = restart ]; then 
    bash ./.bootcode.sh
  fi
  if [ "$userInput" = exit ]; then 
    echo "Exiting.."
    break
  fi
done
else
./home/$LOGIN/.usrexec.js
while true; do
  read -p "$LOGIN@BUMP-SERVICE:$ " userInput
  if [ "$userInput" = clear ]; then
    clear
  fi
  if [ "$userInput" = settings ]; then
    cd ./usr/bin/bash
    nano ../../../set.json
    cd ../../..
  fi
  if [ "$userInput" = nano ]; then
    nano
  fi
  if [ "$userInput" = kirk-install ]; then
    bash ./usr/bin/bash/kirk-install.sh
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
