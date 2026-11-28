## Disk Management in Linux Session 1

```bash
# List of all block disk
$ lsblk

# To see the a specific list of disk details
$ sudo fdisk -l /dev/sda

# To see all the disk in details
$ sudo fdisk -l

# Disk Related Information
# Kernel Ring buffer machine
$ dmesg

# for a specific disk information in sda | nvme
$ dmesg | grep sda
$ dmesg | grep nvme

# To see everything about disk related Information
$ lshw

# To see information about case disk
$ lsscsi
$ cat /proc/scsi/scsi

# How to erase data from the harddrive.
# $ badblock
$ lsblk
$ badblock -ws /dev/nvme0n1p1
$ badblock -ws /dev/sda

# dd = Disk Destroyer
$ dd if=/dev/zero of=/dev/sda

# Check the drive file. it's in block format
$ ls -l /dev/sda

# Creating and Adding a Disk. After adding a disk we need to reboot it. But if we don't want to stop the server then. On the go
# Create a new Storage for the machine

$ lsblk     # The new block will be not shown here

# We need to rescan manual
$ ls /sys/class/scsi_host/ | while read host ; do echo "----" > /sys/class/scsi_host/$host/scan;done
$ bash ./ReScan.sh

# OR Sudo Privileged
for host in /sys/class/scsi_host/host*; do
    if [[ -e "$host/scan" ]]; then
        echo "- - -" > "$host/scan"
        echo "Scanned: $(basename "$host")"
    fi
done
```

## fdisk

### MBR

```bash
# ========
# == MBR==
# ========
# In MBR = Master Boot Record
# In fdisk You can create 4 Primary partition
# fdisk is only used for MBR

$ sudo fdisk -l /dev/sda1

# MBR = 4 primary partition
# MBR = 3 Primary, 1 Extended
# MBR = 1 Extended, logical Partition

# Up to 2tb
```

### GTP=GUID

```bash
# You need UEFI
# GPT = 128 Primary partitions
$ gdisk -l /dev/sda
$ partprobe

# Create a partition using partprobe
$ cat /proc/partitions

# Creating a partition in the disk /dev/sdb
# t = For type Changed
$ sudo fdisk /dev/sda
$ n
$ p
$ 1
## Enter Size
$ p
# For kernel ReScan
$ partprobe /dev/sda

# ==========================================
# Store the Data into one Specific Partition
# ==========================================

$ sudo mkdir /data

# we need to format the disk based on the OS
# mkfs = Make File System (You can't reduce the file System)
$ sudo mkfs.xfs /dev/sda1
$ lsblk -f
$ blkid /dev/sda1

# Mount the directory into a partition
$ mount /dev/sda1 /data

# Create Some file into the /data folder
$ cd /data
$ touch file{1..100}.txt

# Now the file is stored on the Disk. TO check it out
$ umount /data
$ ls

```

Note:
fdisk=MBR
gdisk=GPT
parted=Both
