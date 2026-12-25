#!/usr/bin/bash
# Failsafe when you didn't assign the bump directory in your .bashrc.
export BUMP='.'
echo "Set the BUMP Target to \"$BUMP\"."
# Separator.
node ./.bootcode.js
bash ./usr/bin/bash/shell.sh
