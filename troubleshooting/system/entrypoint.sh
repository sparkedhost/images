#!/bin/bash

# Hardware access depends on which devices the host exposes.
report() {
    printf '\n--- %s ---\n' "$1"
    shift
    "$@" || printf 'Check failed: %s\n' "$1" >&2
}

report "Kernel" uname -srmo
report "Uptime and load" uptime
report "CPU" lscpu
report "Memory" free -h
report "Filesystem usage" df -h -x tmpfs -x devtmpfs
report "Block devices" lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINTS
report "Disk I/O" iostat -dxz
if [[ -r /proc/mdstat ]]; then
    report "Software RAID" cat /proc/mdstat
fi
report "NVMe devices" nvme list
report "SMART devices" smartctl --scan
report "PCI devices" lspci
report "Sensors" sensors
report "Network interfaces" ip -brief address
