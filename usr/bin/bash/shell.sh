#!/usr/bin/bash
paplay $BUMP/usr/share/sounds/serve_message.mp3
clear
read -p "$HOSTNAME Login: " login
export LOGIN="$login"
if [ "$LOGIN" = "root" ]; then
# Execute scripts for root user.
  chmod 755 ./root/
  node ./root/.usrexec.js
  source ./root/.bashrc
# Separator.
while true; do
read -p "$LOGIN@$HOSTNAME:# " userInput
  if [ "$userInput" = exit ]; then 
    echo "Exiting.."
    break
  else
    ./usr/bin/bash/$userInput
  fi
done
else
node ./home/$LOGIN/.usrexec.js
chmod 755 ./home/$LOGIN
source ./home/$LOGIN/.bashrc
while true; do
read -p "$LOGIN@$HOSTNAME:$ " userInput
  if [ "$userInput" = exit ]; then 
    echo "Exiting.."
    break
  else
    ./usr/bin/bash/$userInput
  fi
done
fi
