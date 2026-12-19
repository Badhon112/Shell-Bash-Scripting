# Chapter 1

1. **What is LV (Logical Volume)**
   - Volume management creates a abstraction over physical storage. Allows us to create logical storage volume. This provide much more greater flexibility in a number of ways than using physical storage device. With a Logical volume you are not restricted to physical disk sizes. In addition the hardware storage configuration is hidden from the software so it can be resized and moved without stopping application or unmount the file storage.

2. **LV provide the following advantage over Physical storage.**
   - _Flexibility Capacity_ : When using logical volume file system can extend multiple disks. we can aggregate multiple disk into a single logical volume
   - _Resizeable Storage Pools_ : We can extend and reduce LV size by using some software commands. without reformating, remount, and repartitioning the underlying disk devices.
   - _Online data Relocation_, _Convenient device naming_, _Disk Striping_, _Mirroring Volumes_, _Volume Snapshot_

3. **What is physical volume (PV). How to Create Logical Volume (LV)**
   - The underlying physical storage unit of an LVM is a block device such as a partition or whole disk. This devices as initialize as an lVM Physical Volume.
   - _To create a LVM logical volume_. The physical volume combine into a volume Group (VG). This create a pool of disk space out of which LVM volume groups (LVs) can be allocated. This process analogous to the way in which disk are divided into partitions. A LV is used by file system and applications like Database.

![LVM](../Disk-Man/LVM-Snapshot.png)

4. **The Clustered Logical Volume Manager (CLVM)**
   - The CLVM is an extension of LVM that allows multiple linux server (Node) to manage shared LVM storage simultaneously.

# Chapter 2

1. **Physical Volume**
   - The underlying physical storage unit of an LVM Logical volume is a block deices such as a partition or whole disk. To use the device of an lVM Logical volume the device must be initialized as a physical volume

2. **Multiple Partitions on a Disk**
   - _Administrative convenience_ : Administrative Convenience means organize storage into separate area to make system administration easies. Like if i have 100 GB of single storage. We collect log file in /log. Take backup in /backup. and /Home for work. The Log will generate in /log. and the /Home directory remain free space.
   - _Striping Performance_ : Striping is a storage technique where data is distributed into multiple physical disk to improve read/write performance. Instead of writing all data in a single disk. the system distribute data across multiple disks.

3. **Volume Groups**
   - Physical volume are combined into a Volume Group. This create a pool of disk space out of which logical volume can be allocated.

4. **LVM Extents**
   - _Extents_ : In linux LVM extents are a smallest units of Volume Group. It is a fixed sized chunks of storage that LVM used to slice up the disk and allocated space to logical volumes
   - _Physical Extents_ : When we create a PV. LVM divides it into a small, equal sized block called physical extents.
   - _Logical Extents_ : A logical volume is also divided into units called Logical Extents (LE).
   - _Here's the important relationship_
     - PE : Physical Extent (On the physical storage)
     - LE : Logical Extent (Inside the logical volume)

5. **LVM Logical Volumes**
   - In LVM a volume group is divided up into logical volumes. THere are 3 types of LVM Logical Volume, Liner Volume, Striped Volume and mirrored Volume. The main difference is how LVM distribute and stores data across physical storage devices.

- _Liner Volume_ : A liner Volume combines storage from one or more Physical Volume and allocated it sequentially. Imagine we have 2 physical disk : /dev/sdb (10 GB) /dev/sdc (10GB). You create one 15GB LV. LV allocated First 10 GB from Disk 1. Remaining 5 GB from Disk 2.

```bash
# Code
$ sudo pvcreate /dev/sdb /dev/sdc
$ sudo vgcreate vg_liner /dev/sdb /dev/sdc
$ sudo lvcreate --size 15GB --name lv_liner vg_liner
```

- _Striped Volume_ : A Striped Volume distribute data across multiple physical disk in small chunks called stripes. Unlike Liner Volume, which allocated sequentially, striped volume distribute data across disks. Suppose you have 2 disks; Disk 1 = 10GB, Disk 20GB. You created 10GB striped LV. LVM distribute data across both disks.

```bash
# Code
$ sudo pvcreate /dev/sdb /dev/sdc
$ sudo vgcreate vg_striped /dev/sdb /dev/sdc
$ sudo lvcreate -i 2 -I 64 --size 10GB --name lv_striped vg_striped

# -i 2 : Two stripes across two PVs.
# -I 64 : 64 KB Stripes Size
```

- _Mirrored Logical Volume_ : A Mirror Volume stores duplicate copies of data on separate physical disk. The purpose is data protection and availability.

**Note** : There are some different type of LV Like, Thin Volume, Snapshot Volume, Thinly-Provisioned Snapshot Volume. It is related to storage allocation, snapshots, and efficient storage management.

- **Thin Volume** : A Thin Volume is a logical volume that allocates physical storage only when data is actually written, rather then reserving its entire virtual size upfront. This is called Thin Provisioning.

**Example** : Suppose you have 100 GB Volume Group, You create a thin pool of 50 GB. Inside the pool you create a thin LV of size 100GB. How it's that possible. Because LVM doesn't immediately reserve 100GB Of Physical Storage. It allocated storage as data is written.

_Why Use It_ : Imagine of immediately allocating 100 GB to every VM. 