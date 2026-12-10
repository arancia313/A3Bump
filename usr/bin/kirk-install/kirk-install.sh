#!/usr/bin/bash
echo "Installing for $USER platform."
sudo echo "{"origin":"Bump","user":"$USER","kirk":1}" > $HOME/.prone.json
sudo chown -R $USER:$USER $HOME/.prone.json
# Confirm that the installaton is finished at the end.
echo "Installation finished. No error reported."