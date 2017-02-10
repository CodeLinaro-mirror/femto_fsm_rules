#!/usr/bin/make
#
# -*-makefile-*-
#

# Kernel headers installed by Android kernel causes the following build errors
# in udev due to incompatible scsi headers.
#
# --------------------------------------- BEGIN -------------------------------
# src/cdrom_id/cdrom_id.c: In function 'scsi_cmd_init':
# src/cdrom_id/cdrom_id.c:168:28: error: 'SG_FLAG_LUN_INHIBIT' undeclared (first use in this function)
#          cmd->sg_io.flags = SG_FLAG_LUN_INHIBIT | SG_FLAG_DIRECT_IO;
#                             ^
# In file included from src/ata_id/ata_id.c:34:0:
# ../../sysroot-target/kernel-headers/include/scsi/scsi_ioctl.h:49:2: error: unknown type name '__u32'
#   __u32 dev_id;
#   ^
# ../../sysroot-target/kernel-headers/include/scsi/scsi_ioctl.h:50:2: error: unknown type name '__u32'
#   __u32 host_unique_id;
#   ^
# ../../sysroot-target/kernel-headers/include/scsi/scsi_ioctl.h:55:2: error: unknown type name '__u32'
#   __u32 host_port_id;
#   ^
# ---------------------------------------  END  -------------------------------
#
# Unset UDEV_CONF_ENV set by default udev.make since we do not want to pass the
# compiler option "-I$(KERNEL_HEADERS_INCLUDE_DIR)" via CPPFLAGS. Doing this
# will ensure that udev build takes only the headers provided by toolchain that
# is known to work with udev build.
#
UDEV_CONF_ENV :=

# vim: syntax=make

