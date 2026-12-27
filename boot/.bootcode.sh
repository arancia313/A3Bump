#!/usr/bin/bash
# Failsafe when you didn't assign the bump directory in your .bashrc.
export BUMP='.'

echo "Set the BUMP Target to \"$BUMP\"."
# Separator.
node ./boot/.bootcode.js
if [ $BASHMODE = 0 ]; then
  bash ./usr/bin/bash/shell.sh
fi
if [ $BASHMODE = 1 ]; then
  bash ./bin/sh/shell.sh
fi