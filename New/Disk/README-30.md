## Session-30 | Filesystems & Mounting in Linux

**Q1. What is File System**
The Linux file system is the structure and method uses to organize, store, and access data on storage devices. It arranges everything into a single tree starting from the root directory.
File system is the way of organization of the file in your partition. Beside

```bash
# Information About File System
$ man fs

# If we want to find out the current file system are supported in my machine/linux server. Kernel will provide the information about all the file system that are loaded.
$ cat /proc/filesystems

# To see the by default using the file system
$ cat /proc/filesystems | grep -v nodev

# AutoDetected FileSystem
$ cat /etc/filesystems

# Details about mount
$ man mount

# Journaling : File Systems that maintain a journal  of changes before they are committed to the main file system, ensuring data integrity in case  of system crashes or power failures.

# ext2
$ ls -l /sbin/mkfs
$ ls -l /sbin/mke2fs

# ext3
# xfs :
# vfat = fat, fat 12, fat 32 & msdos
# iso 9660 = ISO Image of CD/DVD
# swap = swap space =

# ===========================================
## How to make a fs on partition
$ ls -lS /sbin/mk*
# Checking How many file System are there
# ===========================================

$ lsblk
$ mount /dev/sdb /test/

# How to create a file System
$ lsblk
$ ls -Ls /sbin/mk*
$ mke2fs /dev/sdb

# Details about a partition
$ blkid /dev/sdb

# Now mount the file
$ mount /dev/sdb /test/


# To mount a file system permanent /etc/fstab
$ cat /etc/fstab

# If your file system is mounted then it will show to the df command
$ df

# To see the details about the mount file system
$ mount
$ cat /etc/mtab

# Permanent mount a file System
$ lsblk -f  # Copy the drive UUID
# $ vim /etc/fstab
#     UUID= <UUID>    /test   ext2    defaults
sudo tee -a /etc/fstab <<EOF
UUID=YOUR-UUID /test ext2 defaults 0 0
EOF

$ mount -af

## Mount and Unmount

## Unmount a directory
$ umount /test

## Mount a directory
# If your mount information in the /etc/fstab then
$ mount -a

# Else
$ mount -t ext2 /dev/sdb /test
$ mount /dev/sdb /test

# Then Check
$ df -h
$ df

## Check Mount Details
$ cat /proc/mounts

# ==========
The /etc/mtab file are update from the mount command,
And the /etc/proc file are update from the kernel
# ==========

# df command, Mount Information
$ df 
$ df -T
$ df -th

# du = Disk usages Command.
# To check the directory size or information
$ du -sh /boot

# dmesg
$ dmesg | grep sdb

```
