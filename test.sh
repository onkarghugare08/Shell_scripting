#!/bin/bash

set -euo pipefail

echo "Testing undefined variable..."

echo "$UNDEFINED_VARIABLE"

echo "This line will not execute"
