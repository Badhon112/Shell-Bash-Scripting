#!/bin/bash
echo "================================"
echo " Starting Storage Device Rescan"
echo "================================"

# 1. Rescan all SCSI hosts
echo ""
echo "[+] Rescanning SCSI devices..."

for host in /sys/class/scsi_host/host*; do
    if [[ -e "$host/scan" ]]; then
        echo "- - -" > "$host/scan"
        echo "Scanned: $(basename "$host")"
    fi
done

# 2. Rescan SATA devices (AHCI/SATA controllers)
echo ""
echo "[+] Rescanning SATA devices..."

for host in /sys/class/ata_port/ata*; do
    if [[ -e "$host" ]]; then
        echo "Rescanning: $(basename "$host")"
        echo "- - -" > "$host/scan" 2>/dev/null || true
    fi
done

# 3. Display detected storage devices
echo ""
echo "[+] Current storage devices:"
lsblk

echo ""
echo "================================"
echo " Storage Rescan Completed"
echo "================================"
