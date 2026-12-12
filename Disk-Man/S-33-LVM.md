# Resize Logical Volume (LVM) in Linux | Extend/Reduce LVM

```bash
# The Physical Volume group is : /dev/sdb1 = 3GB /dev/sdb2 = 3GB /dev/sdb3 = 4GB
# Volume Group name is : vg_0, and the Size is 10GB
# Logical Volume name is : lv_0, From vg_0, And the Size is 5GB
# LVM Location is /dev/vg_0/lv_0 and the file Format is ext4.

# Extended LVM
# For extend the lvm add + sign
# For Overall lvm size don't add + sign
# -L : The Size that we want
# -n : Name of the lv
# -r : resize of the LV

# Add 1000MB Size of storage
$ sudo lvextend -L +1000M /dev/vg_0/lv_0

# For overall Size of Storage
$ sudo lvextend -L 2GB /dev/vg_0/lv_0

# After Extend the Size of LV. The LV get extended but on the mount system it didn't Update. That why we need resize2fs
$ df -hT
$ resize2fs /dev/vg_0/lv_0
$ df -hT


# Extended lvm but no space in Volume Group.

# Extended the Volume Group
# Create a new Disk Partition /dev/sdc1

# Add the Disk Partition to the vg_0
$ vgextend vg_0 /dev/sdc1

# Extend LVM
$ lvextend -L 7G /dev/vg_0/lv_0 -r

# if we use -r then we don't need to do this
$ df -hT
$ resize2fs /dev/vg_0/lv_0
$ df -hT


# How to reduce The LVM From 7GB to 5GB
$ umount /dev/vg_0/lv_0 
# /
$ umount /LVM

# 1. Check the File System
# -f : Force Fully
$ fsck -f /dev/vg_0/lv_0

# 2. Resize the LV
$ resize2fs /dev/vg_0/lv_0 5G

# 3. Reduce the lv from 7GB to 5GB
$ lvreduce -l 5G /dev/vg_0/lv_0
$ resize2fs /dev/vg_0/lv_0 5G

# 4. Mount the System
$ mount /dev/vg_0/lv_0 /LVM

```
