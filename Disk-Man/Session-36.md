# Session-36 | Merge/Split Volume Groups in Linux | Merge/Split Volume Groups

```bash
# Merge Volume Group
$ vgchange -an vg2

$ vgmerge vg1 vg2


# Split Volume Group
$ vgchange -an vg1

# from vg1 to vg2 . and different PV.
$ vgsplit vg1 vg2 /dev/sda2

```

# Session-37 | Migrate Physical Volumes (PVs) & LVM From One Disk To Another in RHEL 8

```bash

```
