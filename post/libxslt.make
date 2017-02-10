#!/usr/bin/make
#
# -*-makefile-*-
#

#
# FTP access to external servers do not work for us - add http for redundancy.
#
LIBXSLT_URL += \
	http://xmlsoft.org/sources/$(LIBXSLT).$(LIBXSLT_SUFFIX)

# vim: syntax=make

