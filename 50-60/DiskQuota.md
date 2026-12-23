# Disk Quota Management for Users & Groups on EXT4 Filesystem in RHEL 8

How to configure User Disk Quota in RHEL 10

A disk quota is used to limit the amount of disk space a user or group can consume on a Linux Filesystem. In RHEL 10. the default Filesystem is XFS.

**Learn basic concepts of disk quota**
Soft Limit, Hard Limit, Grace Limit, Block Size, Inode Number.

**And Linux Disk quota Management commands**
quotacheck, edquota, quota, repquota, quotaoff and quotaon

**Basic Concepts of Disk quota**
If you are only one person who uses the disk, there is no need to implement quota at all. But if there are multiple users who use the same disk. quota are the best ways to control the individual users from monopolizing entire disk space. A user limited by disk quotas can't use additional disk space beyond his limit. Fro example suppose there are four user. user a, user b, user c, user d. Without quota any user can use entire disk space. leaving no space for other users. THis situation is very common in shared environment such as web hosting.

- **Disk Quota**
  - _Block Quota_ : On the basis of free space
    - _Soft Quota_ : Mini. Warning
    - _hard Quota_ : Maxi. Warning
  - _Inode Quota_ : On the basis to files & Directory
    - _Soft Quota_ : Mini Warning
    - _Hard Quota_ : Maxi. Warning

```bash

# First Setup the Drive and Mount Directory in the fstab
$ sudo fdisk /dev/sda
$ mkfs.ext4 /dev/sda1
$ cd /
$ sudo mkdir NewFolder
$ sudo vim /etc/fstab
> /dev/sda1     /NewFolder      ext4    defaults,userquota,groupquota   0 0
$ mount -a
$ df -hT

```





```bash
# To Implement Disk Quota We need to have a disk and the format is ext4. /dev/sdb1
$ sudo fdisk /dev/sda
$ sudo mkfs.ext4 /dev/sda1
$ cd /
$ sudo mkdir quotadir

# Mount the Directory to the group /dev/sda1
$ sudo vim /etc/fstab
-> UUID=""  /quotadir   ext4    defaults,userquota,grpquota     0   0
> /dev/sda4     /malik      xfs     defaults,userquota      0 0
$ mount -a
$ mount | grep quotadir

# We need to have some user and group
$ useradd a
$ useradd b
$ useradd c
$ useradd d

$ groupadd quotagroup

# Add some user to this group
$ usermod -g quotagroup c
$ usermod -g quotagroup d

```
