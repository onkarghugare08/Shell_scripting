#!/bin/bash

set -e

echo "Creating directory..."

mkdir /tmp/devops-test || echo "Directory already exists"

cd /tmp/devops-test || {
    echo "Failed to enter directory"
    exit 1
}

touch test.txt || {
    echo "Failed to create file"
    exit 1
}

echo "File created successfully."
echo "Script completed successfully."
