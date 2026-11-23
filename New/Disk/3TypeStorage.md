## Primary Partition, Logical Partition and Extended Partition

A disk partition is a defined storage space on a hard drive. All windows os can lets user divide a hard disk into multiple partitions. In this way making one physical hard disk into several smaller logical partitions.

_About Partition_

A disk partitions is defined storage space on a hard drive. there are 3 kind of storage space. primary, extended, and logical partition. All windows os cal lets users divide a hard disk into multiple partitions. In this way, users can allocated on physical hard disk into several smaller logical partitions. to store classified data, multiple partitions on a disk into several smaller logical partitions. On the disk of computer., the os was installed in one partition and the other partitions care created to store user data. This benefit of such arrangement is when there is any problem on the OS . The Os partition can be removed totally, and erased everything. but the remain partition does not affect the data partition.

Some users may split a hard disk into multiple partitions because smaller partitions offer smaller cluster size. A cluster size is a smaller chunk of data which the partition can store. A large partitions might have a cluster size of 64KB. The cluster size can be defined the size of the storage. In a smaller partition that file might only require 2Kb to be stored.You can create, delete and format a partition

Partition is a part of a computer hard disk that functions like a separate disk. Separated partition format share your computer memory and storage space. Partition allow you to install more then one os on the computer.

Volume is a storage area on a hard disk that is formate with a file system. Volumes have drive letters assigned to them.

_Tip_ : Usually partitions and volume can serve as alternative to each other. When we describe something about computer for they functions nearly the same. The biggest different is "partition" is a term used for basic disk while "volume" is for dynamic disk.
partition and volume are not inter changeable terms. A simple partition on a Basic Disk usually contains one volume. but a volume can span multiple disk area.

## The following is Disk Partition Related Glossary

**_Primary Partition and Active Partition_**

**Primary Partition** : A primary partition is a partition type created on a physical disk. It can contain an os System, files or data.

- An MBR(Master Boot Record) disk support of 4 primary partition
- You can install an OS on a primary partition.
- A primary partition does not automatically mean it is bootable or active.
- It can be formatted with filesystems such as NTFS or ext4

**Active Partition** : The Active partition is the primary marked as the boot partitions in an MBR-partitioned disk.

- It tell the traditional BIOS/MBR boot process which partition to look at for boot files.
- Only one partition per MBR disk normally marked active.
- It must container all the necessary boot files is normally marked active.
- An Active does not necessary contain the windows OS itself

_If there is only one partition installed on a hard disk, then it is automatically activated. If there are more than one system, user can manually set a system partition active partition._

---

**_Extended Partition and Logical Partition_**

Because the primary only can be created four maximum, this need to use extended Partition to brake the limitation of 4 partition. In an extended partition you can create unlimited logical drivers. you can store data in the logical partition similar with primary partition. But the extended partitions is not used for store data. because the extended partition is used to hold the logical partition. At the same type there can be only one extended partition on a single disk.

**Extended Partition** : An HDD may contain only one extended partition, but that extended partition ca be subdivided into multiple logical partitions. DOS/Windows may than assign a unique drive letter to each logical partition.

**Logical Drive** : Also called logical partition. A volume created within an extended partitions on a basic disk. A logical drive can be formatted and assigned a drive letter. But can't host an OS.
