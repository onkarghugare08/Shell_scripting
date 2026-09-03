#!/bin/bash

show_local() {
    local message="I am inside the function"
    echo "$message"
}

show_global() {
    message="I am a global variable"
    echo "$message"
}

show_local

echo "Outside function:"
echo "${message:-message is not available}"

show_global

echo "Outside function:"
echo "$message"
