#!/bin/zsh

show_error() {
  echo
  echo "Fix errors and RUN again."
  echo "Allow Terminal in"
  echo "    System Settings > Privacy & Security > Automation"
  echo "    System Settings > Privacy & Security > Device Control and Data Access"
  echo "and run this script again."
  echo
  exit 1
}

if defaults read NSGlobalDomain NSNavPanelExpandedStateForSaveMode | grep 1 > /dev/null
then

  echo ""
  echo " --- After Reboot setup."
  echo ""

  if ! ./macOS/guiSetup.sh ./macOS/afterRebootSetup ; then show_error ; fi

  echo "Opening applications that need first setup & sync ..."
  for app in Messages Music Calendar Notes Reminders Photos
  do
    open -a "${app}"
    sleep 3
  done

else
  
  echo "*********************************************************"
  echo ""
  echo "        RUN ./initialSetup.sh"
  echo ""
  echo "        Reboot Mac"
  echo ""
  echo "   Then run this script: $0"
  echo ""
  echo "*********************************************************"

fi

