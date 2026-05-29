### AnyKernel3 Ramdisk Mod Script
## osm0sis @ xda-developers
## Edited for Xiaomi Mi 9T / Redmi K20 (davinci)

### AnyKernel setup
# global properties
properties() { '
kernel.string=Davinci Lineage20 Kernel with Sukisu-Ultra v3.1.8 by n4siKvn1ng
do.devicecheck=1
do.modules=0
do.systemless=1
do.cleanup=1
do.cleanuponabort=0
device.name1=davinci
device.name2=davinciin
device.name3=
device.name4=
device.name5=
supported.versions=
supported.patchlevels=
supported.vendorpatchlevels=
'; } # end properties


### AnyKernel install
## boot files attributes
boot_attributes() {
set_perm_recursive 0 0 755 644 $RAMDISK/*;
set_perm_recursive 0 0 750 750 $RAMDISK/init* $RAMDISK/sbin;
} # end attributes

# boot shell variables
# davinci is non-A/B, so keep IS_SLOT_DEVICE=0.
# BLOCK=boot lets AnyKernel3 resolve /dev/block/by-name/boot automatically.
BLOCK=boot;
IS_SLOT_DEVICE=0;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=auto;

# import functions/variables and setup patching - see for reference (DO NOT REMOVE)
. tools/ak3-core.sh;

# boot install
# This zip only replaces the kernel Image.gz and keeps the current ROM ramdisk.
dump_boot;
write_boot;
## end boot install
