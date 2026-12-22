# Create & Manage RAID-5 In Linux

**Advantages of Raid 5**

- Read data transactions are very fast while write data transactions are somewhat slower.
- If a drive fails, you still have access to all data, even while the failed. You still have access to all data, even while the failed drive is being replaced and the storage controller rebuild the data on the new drive.

**Disadvantages of RAID 5**

- Drive failures have an effect on throughout, although this is still acceptable
- THis is complex Technology.

```bash
# Raid 5 Configure. Need 3 storage drive
# /dev/sdb
# /dev/sdc
# /dev/sdd

$ sudo yum install mdadm -y
$ sudo mdadm --create /dev/mb5 --level=5 --raid-devices=3 /dev/sdb /dev/sdc /dev/sdd
$ sudo mdadm -D /dev/mb5
$ cat /proc/mdstat

# Make A file System and Mount the Drive
$ sudo mkfs.ext5 /dev/md5
$ sudo mkdir /NewFolder
$ sudo mount /dev/md5 /NewFolder

# Faulty A disk | Destroy a Disk
$ sudo mdadm --manage /dev/mb5 --fail /dev/sdb

# Remove A Disk 
$ sudo mdadm --remove /dev/sdb

# Attach A Disk
$ sudo mdadm /dev/mb5 --add /dev/sde

```
