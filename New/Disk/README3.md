## Disk Management in Linux Session 1

```bash
# List of all block disk
$ lsblk

# To see the a specific list of disk details
$ sudo fdisk -l /dev/sda

# To see all the disk in details
$ sudo fdisk -l

# Disk Related Information
$ dmesg

# for a specific disk information in sda | nvme
$ dmesg | grep sda
$ dmesg | grep nvme
```
