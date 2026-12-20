# LVM

## Session-37 | Migrate Physical Volumes (PVs) & LVM From One Disk To Another in RHEL 8

```bash
# To migrate Data From One Disk to Another using LVM. First we need to have 2 Disk. then format the 2 disk in LVM so that it sho like this
$ lsblk
    # nvme1n1       259:4    0    1G  0 disk
    # └─nvme1n1p1   259:7    0 1023M  0 part
    # nvme2n1       259:5    0    1G  0 disk
    # └─nvme2n1p1   259:8    0 1023M  0 part

## ===========================
## Now First The Disk that have the data For example you create an logical Volume And Mount the Directory (NewFolder) on the disk /dev/nvme1n1p1. Lets create the working Disk
## ===========================

$ sudo pvcreate /dev/nvme1n1p1
$ sudo vgcreate vg_0 /dev/nvme1n1p1
$ sudo lvcreate --size 1000M --name lv_0 vg_0
$ mkfs.ext4 /dev/vg_0/lv_0
$ cd /
$ sudo mkdir NewFolder
$ sudo mount /dev/vg_0/lv_0 /NewFolder
$ sudo cd NewFolder
$ sudo touch file{1..10}.txt
$ sudo touch badhon.txt
# Check the Checksum of the file so that after migrating the data we can check the data is in correct format or not
$ sudo md5sum badhon.txt


## ===========================
# Important: The data is store on the disk not in the LV. In this case the data is present on /dev/nvme1n1p1. We need to Migrate the data on /dev/nvme2n1p1
## ===========================

$ sudo pvcreate /dev/nvme2n1p1
$ sudo vgextend vg_0 /dev/nvme2n1p1

# Syntax:
# lv_0 : Name Of that logical Volume That we want to migrate
# /dev/nvme1n1p1 : The present Directory where the data is present
# /dev/nvme2n1p1 : The disk where we want to migrate
# pvmove --name lv_0 /dev/nvme1n1p1 /dev/nvme2n1p1
$ pvmove -n lv_0 /dev/nvme1n1p1 /dev/nvme2n1p1

# After that we want to remove the disk where data is present before /dev/nvme1n1p1
$ vgreduce vg_0 /dev/nvme1n1p1
$ pvremove /dev/nvme1n1p1


```

## Session-38 | Migrate LVM Data Disk From One Machine To Another in RHEL 8

```bash
# -l = --extents = extent Number
# -L = --size = Size Define
# -n = --name = Name

##===========
##  Server 1
##===========

# After create and store data in the lv
# deactive the Volume Group
$ sudo vgchange -an VolGrp
$ vgexport VolGrp
$ vgs # with x include
$ init 0

# Remove the Disk from the server 1 and attached on server 2

## ==========
## Server 2
## ==========
$ pvs
$ vgs
$ pvscan
$ vgimport VolGrp
$ sudo vgchange -ay VolGrp
$ sudo lvscan
$ mount /dev/VolGrp/lv0 /NewFolder q    pi[
ska/'.X;/.A]

```

## Session-39 | Setup Thin Provisioning Volumes in Logical Volume (LVM) in RHEL 8

```bash
## What is Thin Provisioning?
# It is a technique where LVM creates a logically large volume, but it allocates real disk space only data is written.

# Thin Pool (Most Important)

# Thin Pool = Water Tank
# Water Tank = 500 Liters

# Thin Volume = Multiple buckets assigned to people


## Why we do this ?
# -> To avoid wasting Disk space: If you give 200GB normal LV to a user, 200GB is reserved immediately even if user uses only 5GB.

# Task : Configure LVM Thin Provisioning on RHEL Server
# On REHL Server, using disk /dev/sdb, perform the following:
1. Create a 4GB Volume Group named vg-thin
2. Create a 3G thin pool named Rhel-thinpool1 inside vg-thin
3. Create a 10G thin-provisioned logical volume named Rhel-thinvol1 in 3G Rhel-thinpool1
4. Extend the thin pool thinpool1 by 500M.
5. Format RHEL-thinvol1 with the XFS filesystem.
6. Create mount point /thinvol1 and mount the volume there.
7. Configure the filesystem to mount persistently at boot.


# =======================
# ==========ANS=========
# =======================

# We have a 5 GB of disk storage /dev/nvme0n1
# Create PV
$ sudo pvcreate /dev/nvme1n1p1

# Create VG
$ sudo vgcreate vg-thin /dev/nvme1n1p1

# Create thin Pool
$ sudo lvcreate -L 3G -T vg-thin -n Rhel-thinpool1

# Create 10Gb thin LV
$ sudo lvcreate -V 10GB -T vg-thin/Rhel-thinpool1 -n Rhel-thinvol1

# Check thin pool
$ sudo lvs -a

# If you want to extend the Thin Pool
$ sudo lvextend -L +2G vg-thin/Rhel-thinpool1

# Extend thin volume by adding 5GB
$ sudo lvextend -V +5G vg-thin/Rhel-thinvol1


# Format RHEL-thinvol1 with the XFS filesystem
$ lvdisplay
$ sudo mkfs.xfs /dev/vg-thin/Rhel-thinvol1

# Create mount point /thinvol1 and mount the volume there.
$ cd /
$ sudo mkdir thinvol1

# Configure the filesystem to mount persistently at boot.
$ blkid /dev/vg-thin/Rhel-thinvol1
$ sudo vim /etc/fstab
-> UUID=<ID>    /thinvol1   xfs     defaults    0       0


#===========================================================
# Nehra Classes
#===========================================================


```

## Session-42 | Create & Manage Swap Space in Linux | Extend Swap Size in RHEL8 Online
