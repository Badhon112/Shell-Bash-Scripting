# Practical on Raid 0

```bash
# First we need 2 Disk
# /dev/nvme1n1
# /dev/nvme2n1

# Then format the disk using fdisk
$ sudo fdisk /dev/nvme1n1
$ sudo fdisk /dev/nvme2n1
# fb VMware VMFS = t -> fd for Linux raid

# Check Raid  Details
$ cat /proc/mdstat

# We need to install
$ sudo dnf install mdadm -y

# Command to config the Raid
# -C = Create
# -l = Level
# -n = Number of disk
# Disk name
$ sudo mdadm -C /dev/md0 -l 0 -n 2 /dev/nvme1n1p1 /dev/nvme2n1p1
$ sudo mdadm --create /dev/md0 --level=0 --raid-devices=2 /dev/nvme2n1p1 /dev/nvme1n1p1


# See Details About the Raid
# -D = --detail
$ mdadm -D /dev/md0

# Format The Drive and Mount it 
$ mkfs.ext4 /dev/md0
$ mount /dev/md0 /Raid0

# We can create LVM
$ sudo pvcreate /dev/md0

# Stop the Drive
$ mdadm -S /dev/md0

# Check RAID status
$ cat /proc/mdstat
$ sudo mdadm --detail /dev/md0
$ lsblk

# Stop the existing RAID 0
$ sudo mdadm --stop /dev/md0

# Remove RAID metadata
$ sudo mdadm --zero-superblock /dev/nvme2n1p1
$ sudo mdadm --zero-superblock /dev/nvme1n1p1

# Verify
$ sudo mdadm --examine /dev/nvme2n1p1
$ sudo mdadm --examine /dev/nvme1n1p1
```
