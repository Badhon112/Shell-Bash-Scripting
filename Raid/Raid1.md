# RAID 1

**Advantages of RAID 1:**

- Raid 1 offers excellent read speed and write-speed that is comparable to that of a single Drive.
- In case a drive fails, data do not have to be rebuild, they just have to be copied to the replacement drive
- Raid 1 is very simple technology

```bash

# First Check if there is any raid present or not
$ cat /proc/mdstat

# Format at least 2 Disk
# /dev/nvme1n1
# /dev/nvme2n1

# Create a Raid level 2
$ sudo mdadm --create /dev/md1 --level=1 --raid-devices=2 /dev/nvme1n1p1 /dev/nvme2n1p1
$ sudo mdadm -D /dev/md1
$ cat /proc/mdstat

# Create A failed Disk
$ sudo mdadm --manage /dev/md0 --fail /dev/nvme1n1p1


# Add a New Fresh Disk /dev/nvme1n1p1
# First Remove the Failed Disk
$ sudo mdadm /dev/md0 --remove /dev/nvme1n1p1

# Add the New Disk
$ sudo mdadm /dev/md0 --add /dev/nvme3n1p1


```

## Raid 1 Question

```bash
# Create 3 disk
$ lsblk
$ 
```
