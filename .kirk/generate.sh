cat /home/$USER/.prone.json
echo "Generating KIRK configuration file."
echo "const KIRK_DEFAULT = 0;"                                   > $BUMP/etc/default/.kirk.js
echo "const KIRK_TIMEOUT = 0;"                                  >> $BUMP/etc/default/.kirk.js
echo "const KIRK_CMDLINE_LINUX_DEFAULT = \"quiet degenerate\";" >> $BUMP/etc/default/.kirk.js
echo "const KIRK_CMDLINE_LINUX = \"\";"                         >> $BUMP/etc/default/.kirk.js
