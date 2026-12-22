# Session-48 | Create & Manage RAID-6 In Linux

```bash
# Raid 5 Configure. Need 3 storage drive
# /dev/sdb
# /dev/sdc
# /dev/sdd
# /dev/sde

$ sudo yum install mdadm -y
$ sudo mdadm --create /dev/mb6 --level=6 --raid-devices=4 /dev/sdb /dev/sdc /dev/sdd /dev/sde
$ sudo mdadm -D /dev/mb6
$ cat /proc/mdstat

# Make A file System and Mount the Drive
$ sudo mkfs.ext5 /dev/md5
$ sudo mkdir /NewFolder
$ sudo mount /dev/md5 /NewFolder

# Faulty A disk | Destroy a Disk
$ sudo mdadm --manage /dev/mb6 --fail /dev/sdb

# Remove A Disk
$ sudo mdadm --remove /dev/sdb

# Attach A Disk
$ sudo mdadm /dev/mb6 --add /dev/sdf

```
