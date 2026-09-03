#!/bin/bash

if [ "$EUID" -ne 0 ]; then
    echo "Please run this script as root."
fi

apt-get update

packages=("nginx" "curl" "wget")

for package in "${packages[@]}"; do
    if dpkg -s "$package" &> /dev/null && command -v "$package" &> /dev/null; then
        echo "$package is already installed."
    else
        echo "$package is not installed (or broken). Installing..."
        apt-get install -y --reinstall "$package"
        if [ $? -eq 0 ]; then
            echo "$package installed successfully."
        else
            echo "Failed to install $package."
        fi
    fi
done
