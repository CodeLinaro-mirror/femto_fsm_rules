#!/usr/bin/make
#
# -*-makefile-*-
#

#
# FTP access to external servers do not work for us - add http for redundancy.
#
LVM2_URL += \
	http://mirrors.kernel.org/sourceware/lvm2/old/$(LVM2).$(LVM2_SUFFIX)

# vim: syntax=make

