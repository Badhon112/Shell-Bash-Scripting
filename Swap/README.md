## Session-42 | Create & Manage Swap Space in Linux | Extend Swap Size in RHEL8 Online

```bash
# Format and config the hard disk
$ sudo fdisk /dev/sdb
-> 82
$ partprobe

# Create the swap partition /dev/sdb1
$ mkswap /dev/sdb1
$ lsblk -f
$ cat /proc/swaps

# Activate the Swap
$ swapon -a | swapon /dev/sdb1

# Or on the partprobe
$ sudo fdisk -l
$ sudo blkid /dev/sdb1

# You can create a LV to swap. After Creating the LV your lv /dev/vg_0/lv_0
$ mkswap /dev/vg_0/lv_0
$ swapon /dev/vg_0/lv_0

# Set Permanently
$ sudo blkid /dev/vg_0/lv_0
$ sudo nano /etc/fstab
-> UUID=""      none    swap    defaults   0   0

# Check the Swap
$ cat /proc/swaps
$ free -h

# Shutdown the Swap
$ sudo swapoff /dev/vg_0/lv_0

```

## Session-43 | Swap Space, Swap Uses & Working, Swap File & Swappiness In Linux

```bash
# There is a file that check the swappiness of a file. It mean the kernel how % a kernel use the swap disk
$ cat /proc/sys/vm/swappiness

# We can changed the swappiness of a file
$ echo 50 > /proc/sys/vm/swappiness

# Make a file that work Like a Swap Value. Or called it as swappiness.
# Check the Available Empty Space Directory
# Then Create a File
$ cd <Empty_Space_Directory>

# Create a Empty File
$ fallocate -l 1G /swapfile
$ dd if=/dev/zero of=/swapfile bs=1024M count=1
$ ls -lh /swapfile

#  Changed The permission
$ chmod 600 /swapfile

# Convert the File as a SwapValue
$ mkswap /swapfile -v
$ blkid /swapfile

$ sudo swapon -a

$ free -m
```

## Session-44 | Swap Space, Swapping & Swappiness | Using Virtual Hard Drive In Linux

```bash

```
