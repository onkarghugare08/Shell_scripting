#!/bin/bash

set -euo pipefail

show_system_info() {
    echo "========================================"
    echo "        SYSTEM INFORMATION"
    echo "========================================"

    echo "Hostname : $(hostname)"
    echo "OS       : $(. /etc/os-release && echo "$PRETTY_NAME")"
}

show_uptime() {
    echo
    echo "========================================"
    echo "              UPTIME"
    echo "========================================"

    uptime
}

show_disk_usage() {
    echo
    echo "========================================"
    echo "          DISK USAGE"
    echo "========================================"

    df -h
}

show_memory_usage() {
    echo
    echo "========================================"
    echo "         MEMORY USAGE"
    echo "========================================"

    free -h
}

show_top_processes() {
    echo
    echo "========================================"
    echo "       TOP 5 CPU PROCESSES"
    echo "========================================"

    ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6
}

main() {
    show_system_info
    show_uptime
    show_disk_usage
    show_memory_usage
    show_top_processes
}

main
