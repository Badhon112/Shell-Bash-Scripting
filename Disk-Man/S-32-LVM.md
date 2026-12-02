# Logical Volume Manager (LVM)

- Logical Volume Manager (LVM) is an extremely flexible disk management tool.
- Allowing you to create & resize logical disk volumes of multiple physical hard drives with do downtime.
- Logical Volume Manager helps you manage your storage better re-size volumes dynamically

- Logical Volume _(LV)_ = A piece of a VG
- Volume Group _(VG)_ = Collection of PV
- Physical Volume _(PV)_ = Partition marked as usable space for logical volume

![LVM](./LVM.png)

- Physical Volume -> Volume Group -> Logical Volume

---

```bash
# Check Disk Size
$ fdisk

# Create new Partition
$ cfdisk /dev/sdb

# Physical Volume Creating
$ pvcreate /dev/sdb1 /dev/sdb2

# Check how many Physical Volume System are there
$ pvdisplay

# Create a VG group
$ vgcreate vg0 /dev/sdb1 /dev/sdb2

# Display the VG Group
$ vgdisplay

# Create LV
$ lvcreate -L 10G -n lv0 vg0

# Display the lv
$ lvdisplay

# Create a file System ext4
$ mkfs.ext4 /dev/vg0/lv0

# Create a directory and mount temporary
$ mkdir /lvm
$ mount /drv/vg0/lv0 /lvm

# Mount Permanent
$ vim /etc/fstab
-> /dev/vg0/lv0     /lvm    ext4    defaults    0 0
# -> UUID=<UUID_NUMBER>     /lvm    ext4    defaults    0 0

# Check Mount Format
$ mount -a
$ df  -hT

# Create a file of 5 gb
$ dd if=/dev/zero of=/lvm/file1 bs=1024M count=5

# Extend The LVM
$ lvextend -r  -L +5G  /dev/vg0/lv0

# Check the LV
$ df -hT

# =============================
# ======Reduce the LV========
# =============================

# Check Total Size of the Directory

# Total LV Size = 15GB
# Data use Size = 9GB
# Free size = 3GB
# req.size = 9GB + 3GB = 12GB
# reduce.size = 15GB - 12GB = 3GB

# First we need to umount the disk
$ umount /dev/vg0/lv0
$ e2fsck -f /dev/vg0/lv0
$ resize2fs /dev/vg0/lv0 12G
$ lvreduce -L -3G /dev/vg0/lv0

$ mount /dev/vg0/lv0
$ systemctl daemon-reload


# How To extend Volume Group
# Direct move the hard disk into VG
$ lsblk
$ pvcreate /dev/sdb
$ vgextend vg0 /dev/sdb
$ vgdisplay


## Reduce The Volume Group
$ vgreduce vg0 /dev/sdb

# How to delete LVM
$ umount /dev/vg0/lv0
$ lvremove /dev/vg0/lv0

# How to delete Volume Group
$ vgremove vg0

# Delete Physical Volume
$ pvremove /dev/sda1

```

---

# Logical Volume Manager (LM2)

