# Logical Volume (LVM) Feature in Linux

```bash
# First Create 4 partition
$ sudo fdisk /dev/nvme1n1
    => n
    => +2G
    => t
    => 8e
# => 4 Time Until it become
$ lsblk

# Output
    # nvme1n1       259:4    0   8G  0 disk
    # ├─nvme1n1p1   259:9    0   2G  0 part
    # ├─nvme1n1p2   259:10   0   2G  0 part
    # ├─nvme1n1p3   259:11   0   2G  0 part
    # └─nvme1n1p4   259:16   0   2G  0 part

# Then install lvm package
$ sudo dnf install lvm2 -y

# Create a physical volume from the 4 partition
$ sudo pvcreate /dev/nvme1n1p1 /dev/nvme1n1p2 /dev/nvme1n1p3 /dev/nvme1n1p4

# Check the Physical Volume
$ pvs
$ pvdisplay

# Create a logical Volume Group
$ sudo vgcreate vg_group /dev/nvme1n1p1 /dev/nvme1n1p2 /dev/nvme1n1p3 /dev/nvme1n1p4
$ sudo vgs
$ sudo vgdisplay

# Create a LV From that Volume Group
$ sudo lvcreate -L +3 -n lv_group_1 vg_group

# Check the logical volume
$ sudo lvs
$ sudo lvdisplay

# --- Logical volume ---
#   LV Path                /dev/vg_group/lv_group_1
#   LV Name                lv_group_1
#   VG Name                vg_group

# Make A File System of that LV 
$ sudo mkfs.ext4 /dev/vg_group/lv_group_1

# Attack a new PV in the VG
$ vgextend vg_group /dev/sdb2

```
