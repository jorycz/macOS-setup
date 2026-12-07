#!/bin/zsh

### Setup my settings ###

showError() {
  echo "------------ !!! ERROR !!! ------------"
  echo " Apple Script run failed."
  echo " Allow Terminal in"
  echo "     System Settings > Privacy & Security > Automation"
  echo "     System Settings > Privacy & Security > Device Control and Data Access"
  echo " and run this script again."
  echo "------------ !!! ERROR !!! ------------"
  exit 1
}

runScript() {
  if [ -f "${1}" ]
  then
    if ! osascript "${1}"
    then
      showError
    fi
  else
    echo "!!! ERROR !!! Script [ ${1} ] does not exists."
  fi
}

### GO

if [ -z "${1}" ] ; then echo "Nothing to run." ; exit 0 ; fi

echo && echo "---- Setting macOS in GUI ... ----" && echo

if [[ "${1}" =~ applescript$ ]]
then
  echo "Running script [ ${1} ] ..."
  runScript "${1}"
else
  echo "Running all scripts in folder [ ${1} ] ..."
  for scr in $(ls "${1}/"*.applescript)
  do
    echo "RUNNING: $scr"
    runScript "${scr}"
  done
fi

