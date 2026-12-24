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
- The Size must define on KB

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

# Check if the quota is applied on the NewFolder
$ mount | grep NewFolder

```

```bash
# Create some user with some password
# User a,b
$ sudo useradd a
$ sudo useradd b

$ sudo passwd a
$ sudo passwd b

$ sudo groupadd newgroup
$ chmod 777 /newgroup
$ chgrp newgroup /NewFolder
```

**How to configure the disk quota**

- _Disk Quota can be configure in four steps_
  - Enable quota
  - Remount file System
  - Create quota files
  - Configure quota policy

1. **Enable quota**

Linux uses /etc/fstab configuration file to mount all partitions in file system at boot time. This file system at boot time. This file contains all necessary information about the partitions such as partition location at disk, mount point, attributes and other control options which are required to mount a partition. Each entry in this file has six filed.

| Field | Name                        | Description                                                     |
| ----- | --------------------------- | --------------------------------------------------------------- |
| 1     | FileSystem, What to Mount   | Device which we want to mount, /dev/sdb, UUDI                   |
| 2     | Where to Mount, Mount Point | The Directory in main Linux FIle System                         |
| 3     | FileSystem Type             | File System type of device.                                     |
| 4     | Mount Options               | Specifies Mounting Options. defaults,userquota, grpquota        |
| 5     | Dump                        | Used by the dump backup utility, 0 Mean don't include in backup |
| 6     | Automatic Check             | Whether this device should be checked while mounting            |

In order to enable user quota, we have to add userquota in fourth field. To enable group quota we have to add grpquota option in fourth field.

```bash
$ sudo vim/etc/fstab
-> /dev/sdb1    /NewFolder    ext4    defaults,userquota,grpquota   0 0

```

2. **Remount file System**

if partition is not used by any process, we can remount it with following command

```bash
$ mount -o remount /NewFolder | mount -a
$ mount | grep  /NewFolder
```

3. **Create quota files**

This command will create necessary files for quota. Let's understand this command in details.
_quotacheck_ : THis command is used to check to check the quota implementation in partition

```bash
# Enabling the Quota of a particular Folder /NewFolder
$ quotacheck -cug NewFolder
```

| Command | Description                                                          |
| ------- | -------------------------------------------------------------------- |
| c       | This option is used to create the quota files in specified partition |
| u       | This options is used to check the user quota                         |
| g       | THis option is used to check the group quota                         |

Basically this command will check quota entries in specified partition. If aquota.user and aquota.group files are not available in specified partition, it will create them.

```bash
$ quotacheck -cug /NewFolder
$ ls /NewFolder
-> aquota.group   aquota.user   lost+found
```

We need to run above command only once for each partition where we want to config the disk quota.

```bash
$ quotacheck -avug
```

| Command | Description                                                        |
| ------- | ------------------------------------------------------------------ |
| a       | All FileSystem                                                     |
| v       | This option is used to print real time updates as command proceeds |
| u       | This option is used to check user disk quota information           |
| g       | This option is used to check group disk quota information          |

4. **Configuring Quota Policies**

To configure quota policies, we have to define three values; Soft Limit, hard Limit and grace period

- _Soft Limit_ : This limit is flexible. User or group is allowed to cross this limit
- _Hard Limit_ : This is fixed limit. User or group is not allowed to cross this limit.
- _Grace Period_ : This is the time period in which user or group is allowed to use additional space beyond the soft limit.

To configure quota edquota is used. To configure quota for user a use following command.

```bash
$ edquota a
```

This file has seven columns

| Column | Name       | Description                                  |
| ------ | ---------- | -------------------------------------------- |
| 1      | FileSystem | Partition where this quota will apply        |
| 2      | blocks     | Number of blocks currently used by this user |
| 3      | Soft       | Soft Block size limit for user               |
| 4      | hard       | Hard Block size limit for user               |
| 5      | inodes     | Number of inodes currently used by this user |
| 6      | Soft       | Soft Inodes limit for User                   |

Default Block Size is 1KB (1 Block = 1KB)

```bash
# edquota User name
$ edquota a
-> FileSystem   blocks    soft    hard    inodes    soft    hard
-> /dev/sdb1      0      150000   200000    0         10      20
:wc
```

Group quota is also defined in same manner. By Default edquota command us used to set quota for users. to set quota for users. To set quota for group we have ti use _-g_ option with this command. Let's define group quota for group quotatest.

By default grace period is set to seven days. It means user or group will be able to use resources(blocks size or inodes after soft limit) till seven days. After seven days they will be denied to use any additional resources. we can adjust grace period as per our requirement.

```bash
# To set grace period for user, use following command
$ edquota -T [username]

# To set grace period for group, use following command
$ edquota -T -g [GroupName]

# To adjust global grace period, use following command
$ edquota -T

# Lets Configure grace period for user a
$ edquota -T a
=> FileSystem     block grace     inode grace
=> /dev/sdb1        7days           5hours

# Finally enable quota with following Command
$ quotaon /NewFolder

```

**Testing Disk Quota**

| Command               | Description                                |
| --------------------- | ------------------------------------------ |
| quota [user Name]     | To view quota uses by user                 |
| quota -g [Group Name] | To view quota uses by group                |
| repquota -a           | To view quota uses by all users and groups |

---

```bash
# Create a quota File on NewFolder
$ quotacheck -cug /NewFolder
$ cd /NewFolder

# This command will identify the quota format
$ quotacheck -auvg

# Apply Quota on user a
$ quotaon /a

# Edit Quota on User a
$ edquota -T a

# Apply Quota on user b
$ quotaon /b

# Edit Quota on User b
$ edquota b

# Edit Quota on Group newgroup


# Check The Quota on User a and b
$ repquota -v a
$ repquota -v b

```
