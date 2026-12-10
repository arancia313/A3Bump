#!/usr/bin/bash
read -p "Login: " login
export LOGIN="$login"
if [ $LOGIN = root ]; then
$BUMP/root/.usrexec.js
while true; do
read -p "$LOGIN@BUMP-SERVICE:# " userInput
  if [ "$userInput" = clear ]; then
    clear
  fi
  if [ "$userInput" = settings ]; then
    cd ./usr/bin/bash
    nano ../../../set.json
    cd ../../..
  fi
  if [ "$userInput" = kirk-install ]; then
    bash ../kirk-install/kirk-install.sh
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
$BUMP/home/$LOGIN/.usrexec.js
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
  if [ "$userInput" = cd $cd ]; then
    cd "$cd"
  fi
  if [ "$userInput" = nano $nano ]; then
    nano $nano
  fi
  if [ "$userInput" = exit ]; then 
    echo "Exiting.."
    break
  fi
done
fi
