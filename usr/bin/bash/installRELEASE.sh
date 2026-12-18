#!/usr/bin/bash
read -p "Type the package to install: " installinput
exec $BUMP/etc/install-RELEASE/$installinput