```bash
# After Launch a EC2 with adding extra 1GB Volume
$ lsblk
# NAME          MAJ:MIN RM SIZE RO TYPE MOUNTPOINTS
# nvme1n1       259:0    0   1G  0 disk
# nvme0n1       259:1    0   8G  0 disk
# ├─nvme0n1p1   259:2    0   8G  0 part /
# ├─nvme0n1p127 259:3    0   1M  0 part
# └─nvme0n1p128 259:4    0  10M  0 part /boot/efi

# We need to add user that why we need to enable
$ sudo vim /etc/ssh/sshd_config
  PermitRootLogin prohibit-password
  PasswordAuthentication yes
  PermitEmptyPasswords yes

# Restart the sshd, and start the sshd
$ sudo systemctl restart sshd
$ sudo systemctl start sshd

# Create 2 New User and add password
$ sudo useradd a
$ sudo useradd b

$ sudo passwd a
$ sudo passwd b

# Now Format the disk
$ sudo fdisk /dev/nvme1n1
# NAME          MAJ:MIN RM  SIZE RO TYPE MOUNTPOINTS
# nvme1n1       259:0    0    1G  0 disk
# └─nvme1n1p1   259:6    0 1023M  0 part


# Format the Disk with ext4 file Format
$ sudo mkfs.ext4 /dev/nvme1n1p1

# Create a Folder in root
$ cd /
$ sudo mkdir /NewFolder

# Mount the disk with the Folder
$ sudo blkid /dev/nvme1n1p1
$ sudo vim /etc/fstab
-> UUID="ID" /NewFolder ext4 defaults,grpquota,usrquota 0 0
$ sudo mount -a
$ df -hT


# Check the Mount Point
$ mount | grep NewFolder

# Enabling the Quota of a particular Folder /NewFolder
$ quotacheck -cug /NewFolder
$ cd NewFolder
$ ls
-> aquota.group  aquota.user


# This command will identify the quota format
$ quotacheck -auvg

# Apply quota on user a
$ edquota a

```

---

After Create user, Config the disk and create NewFolder

```bash
$ sudo mkdir NewFolder

# Configure the Quota for the NewFolder
$ sudo quotacheck -cug /NewFolder/
$ cd NewFolder
$ ls
-> aquota.group aquota.user

# Start the Quota | On THe Quota
$ cd NewFolder
$ quotacheck -auvg


# Configure the Quota Policy for user a
$ sudo edquota a

# On the Quota NewFolder
$ sudo quotaon NewFolder

# Check individual user quota
$ sudo quota -uv a

# Check all users' quota details
$ sudo repquota -avug

# Check user quota configuration
$ sudo edquota -u a

# How to delete quota
# Disable user and group quotas
$ sudo quotaoff -vug /NewFolder

# Final Touch
$ cd NewFolder
$ sudo quotacheck -cug .
$ sudo quotacheck -auvg
$ sudo quotaon .
$ sudo edquota a
Disk quotas for user a (uid 1001):
Filesystem                   blocks       soft       hard     inodes     soft     hard
/dev/nvme1n1p1                    0        100        100         20       10       20

```

| Command                | Purpose                      |
| ---------------------- | ---------------------------- |
| quota -uv a            | User Quota Details           |
| repquota -avug         | All User\Group quota reports |
| repquota -u /NewFolder | FileSystem user quota report |
| quotaon -p /NewFolder  | Check quota status           |
| edquota -u a           | Edit user Quota              |
| edquota -t             | Check grace period           |
| findmnt /NewFolder     | Check mount information      |

```bash
# the three most useful commands are

# User Quota Details
$ sudo quota -uv a

# FileSystem user quota reports
$ sudo repquota -u /NewFolder

# Check Grace Period
$ edquota -t
```
