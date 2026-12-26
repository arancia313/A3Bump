#!bin/sh
read -p "Login: " login
export LOGIN="$login"
node ./home/$LOGIN/.usrexec.js
echo "Entering simple mode, Access to root is disabled here."
while true; do
read -p "$LOGIN@$HOSTNAME:$ " userInput
if [ "$userInput" = exit ]; then
  echo "Exiting..."
  break
else
  ./bin/sh/$userInput
fi
done
