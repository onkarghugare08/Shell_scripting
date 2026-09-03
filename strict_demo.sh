#!/bin/bash

set -euo pipefail

echo "Script started"

NAME="Onkar"

echo "Name: $NAME"

echo "Testing command failure..."

false

echo "This line will not execute"
