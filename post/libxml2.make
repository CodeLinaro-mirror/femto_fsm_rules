#!/usr/bin/make
#
# -*-makefile-*-
#

#
# FTP access to external servers do not work for us - add http for redundancy.
#
LIBXML2_URL += \
	http://xmlsoft.org/sources/$(LIBXML2).$(LIBXML2_SUFFIX)

# vim: syntax=make

