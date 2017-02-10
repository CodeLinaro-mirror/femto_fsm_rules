#!/usr/bin/make
#
# -*-makefile-*-
#

#
# Add redundant pkgs.fedoraproject.org mirror url.
#
FCGI_URL += \
	http://pkgs.fedoraproject.org/repo/pkgs/fcgi/$(FCGI).$(FCGI_SUFFIX)/$(FCGI_MD5)/$(FCGI).$(FCGI_SUFFIX)

# vim: syntax=make

