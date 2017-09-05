#!/usr/bin/make
#
# -*-makefile-*-
#

#
# Default binutils.make assumes that the last word of 'ld -v' command
# provides the Binutils version used by the toolchain. But newer toolchains
# seem to append more data to it. For example,
#
#   GNU ld (Linaro_Binutils-2017.01) 2.25.2 Linaro 2016_02
#   GNU ld (GNU Binutils) 2.24
#   GNU ld (Sourcery CodeBench Lite 2012.03-57) 2.21.53.20110905
#
# Fix the sed regex to properly extract version information that comes immediately
# after the closing braces ')'.
#
BINUTILS_VERSION	:= $(shell $(CROSS_LD) -v | sed -e 's/.*(.*)[[:space:]]*\([^[:space:]]*\).*$$/\1/g')

#
# Binutils version 2.25.2 that the Linaro 5.4.1-2017.01 toolchain is based on
# was not released as a tarball but instead as a patch for v2.25.1. Use version
# 2.25.1 instead.
#
ifeq ($(BINUTILS_VERSION),2.25.2)
BINUTILS_VERSION	:= 2.25.1
endif

BINUTILS		:= binutils-$(BINUTILS_VERSION)
BINUTILS_URL		:= $(call ptx/mirror, GNU, binutils/$(BINUTILS).$(BINUTILS_SUFFIX))
BINUTILS_SOURCE		:= $(SRCDIR)/$(BINUTILS).$(BINUTILS_SUFFIX)
BINUTILS_DIR		:= $(BUILDDIR)/$(BINUTILS)

# vim: syntax=make

