### SONIWIYU Kernel 7.3.5 - AnyKernel3 installer
## Supports Xiaomi Redmi 3S/3X (land) and Redmi 4A (rolex)

properties() { '
kernel.string=SONIWIYU Kernel 7.3.5
do.devicecheck=1
do.modules=0
do.systemless=0
do.cleanup=1
do.cleanuponabort=0
device.name1=land
device.name2=rolex
device.name3=
device.name4=
device.name5=
supported.versions=
supported.patchlevels=
supported.vendorpatchlevels=
'; }

# Both supported devices use a non-A/B boot partition.
BLOCK=boot
IS_SLOT_DEVICE=0
RAMDISK_COMPRESSION=auto
PATCH_VBMETA_FLAG=auto

# Load AnyKernel3 functions and perform its device/partition checks.
. tools/ak3-core.sh

# Select the matching DTB only after AnyKernel3 has validated the device.
DEVICE=
for PROP in ro.product.device ro.build.product ro.product.vendor.device ro.vendor.product.device; do
  VALUE="$(getprop "$PROP" 2>/dev/null)"
  case "$VALUE" in
    land|rolex)
      DEVICE="$VALUE"
      break
      ;;
  esac
done

case "$DEVICE" in
  land)
    [ -s "$AKHOME/dtb_land" ] || abort "Missing land DTB. Aborting..."
    cp -f "$AKHOME/dtb_land" "$AKHOME/dtb" || abort "Unable to select land DTB. Aborting..."
    ui_print " " "Device: Redmi 3S/3X (land)"
    ;;
  rolex)
    [ -s "$AKHOME/dtb_rolex" ] || abort "Missing rolex DTB. Aborting..."
    cp -f "$AKHOME/dtb_rolex" "$AKHOME/dtb" || abort "Unable to select rolex DTB. Aborting..."
    ui_print " " "Device: Redmi 4A (rolex)"
    ;;
  *)
    abort "Unsupported device. Only land and rolex are supported."
    ;;
esac

[ -s "$AKHOME/Image.gz" ] || abort "Kernel Image.gz is missing. Aborting..."
ui_print " " "Flashing SONIWIYU Kernel 7.3.5..."
ui_print " " "Kernel and matching DTB only; vendor modules are left unchanged."
dump_boot
write_boot
ui_print " " "SONIWIYU Kernel installation complete."
