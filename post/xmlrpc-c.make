#!/usr/bin/make
#
# -*-makefile-*-
#

#
# Use newer version than the one provided by default
#
XMLRPC_C_VERSION	:= 1.39.08
XMLRPC_C_MD5		:= 7602772bc7daa0d13267914f1d9c1552
XMLRPC_C		:= xmlrpc-c-$(XMLRPC_C_VERSION)
XMLRPC_C_SUFFIX		:= tgz
XMLRPC_C_URL		:= $(call ptx/mirror, SF, xmlrpc-c/Xmlrpc-c%20Super%20Stable/$(XMLRPC_C_VERSION)/$(XMLRPC_C).$(XMLRPC_C_SUFFIX))
XMLRPC_C_SOURCE		:= $(SRCDIR)/$(XMLRPC_C).$(XMLRPC_C_SUFFIX)
XMLRPC_C_DIR		:= $(BUILDDIR)/$(XMLRPC_C)

#
# New version of xmlrpc-c does not support --enable-static configure option
#
XMLRPC_C_CONF_OPT := $(filter-out --enable-static,$(XMLRPC_C_CONF_OPT))

# vim: syntax=make

