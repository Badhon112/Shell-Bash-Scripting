# LVM Creation

```bash
# To create a LVM There are 5 step that need to Flow

# 1. Create PV : pvcreate
# 2. Create VG : vgcreate
# 3. Create LV : lvcreate
# 4. Create a FileSystem - mkfs.*
# 5. Mount volume and use

# In storage there are 3 storage directory available with format in LVM : 8E. The storage directory are /dev/sdb1=3GB, /dev/sdb2=3GB, /dev/sdb3=4GB and the combine Storage is 10GB

# The package manager is lvm2. Install the lvm2.
$ sudo dnf install lvm2 -y

## 1. Create PV : pvcreate
$ pvcreate /dev/sdb1 /dev/sdb2 /dev/sdb3
$ pvs
$ pvdisplay

## 2. Create VG : vgcreate
$ vgcreate <Name_of_The_VG> /dev/sdb1 /dev/sdb2 /dev/sdb3
$ vgcreate vg_0 /dev/sdb1 /dev/sdb2 /dev/sdb3
$ vgs
$ vgdisplay

## 3. Create LV : lvcreate
$ lvcreate -L 5GB -n <LV_name> <VG_name>
$ lvcreate -L 5GB -n lv_0 vg_0
$ lvs
$ lvdsiplay

## 4. Create a FileSystem
$ mkfs.ext4 /dev/vg_0/lv_0


## 5. Mount volume and use
$ mkdir -p /LVM_Data
$ mount /dev/vg_0/lv_0 /LVM_Data


```

# LVM - SnapShot Feature

- A storage SnapShot is an instance of data created as a reference point for data protection and disaster recovery purposes.
- Pointing time copy

![LVM - SnapShot](./LVM-Snapshot.png)

- **Advantage and usage of Snapshot**
  - Used for consistence data backup.
  - Disaster recovery purpose
  - Data Recovery
  - To avoid major disruption to the system by any upgrade/change
  - To protect boot/system image

```bash
# Create a snapshot and restore the backup
# Taking a backup of the LVM /dev/vg_0/lv_0
$ lvcreate --size 2G --snapshot --name snapdata1 /dev/vg_0/lv_0

# It will create a new lvm with the name of snapdata1.
# /dev/vg_0/snapdata1

# Now we can check to snap shot data
$ sudo mount /dev/vg_0/snapdata1 /NewSnap

# Restore the Backup
$ umount /dev/vg_0/lv_0
$ lvconvert --merge /dev/vg_0/snapdata1

# Now we need to deactivate the lvm and activate the LVM
# Deactivate the LVM
$ lvchange -an /dev/system/data
# Activate the LVM
$ lvchange -ay /dev/system/data

# Then mount the lv
$ mount /dev/system/data /data
$ du -sh /data

# To remove the snap shot
$ lvremove /dev/vg_0/snapdata1

# COW - Copy on Write

```

# Restore Removed LVM in Linux

```bash
# First create a lv
$ lvcreate --size 5G --name lv_0 vg_0

# Create a ext4 File System
$ mkfs.ext4 /dev/vg_0/lv_0

# Mount the NewFolder Directory
$ mkdir -p /NewFolder
$ mount /dev/vg_0/lv_0 /NewFolder
$ touch file{1..20}.txt

# Delete The LVM and also the data
$ umount /NewFolder
$ lvremove /dev/vg_0/lv_0  # Yes
$ lvs | lvdisplay | lvscan

# Check the LVM, It was deleted

# Restore the LVM In Linux
$ cd /etc/lvm/archive
$ ls -ltrh
$ ls -ltrh | grep vg_0_File_Name # Mansion the volume group name or the last one that deleted

# For test purpose
# Vg_Name = Mansion the volume group that are used to create the Deleted LVM
$ vgcfgrestore VG_Name --test -f /etc/lvm/archive/vg_0_File_Name
$ vgcfgrestore VG_Name -f /etc/lvm/archive/vg_0_File_Name
$ lvscan

# lvchange — Changes the attributes or state of a Logical Volume.
# -a — Controls activation or deactivation.
# y — Yes, activate.

# Activate the specific Logical Volume
$ lvchange -ay /dev/vg_0/lv_0

# Note : You need to recover it first as possible

```
