#!/bin/bash

read -p "Enter the name of service: "  service
read -p "Did you wish to install if it didn't existed"  install

if systemctl list-unit-files --type=service | grep "$service" ; then
      echo "Service $service exists"
      exit 1
elif [[ $install == "yes" ]]; then
	sudo apt-get install $service -y
else
       echo "Service does not exists"

fi
