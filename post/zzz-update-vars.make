#!/usr/bin/make
#
# -*-makefile-*-
#

#
# For every package selected, the ptxdist ptxd_make_world_get.make takes care
# of setting up $(<PKG>_SOURCE) := <PKG>. For those packages that have been
# version upgraded by writing custom rules/post/*.make in this directory, we
# need to run 'pkg_source' macro on them. Let's re-run the macro over all the
# packages just to be safe. Please refer ptxd_make_world_get.make to know more
# about pkg_source macro.
#
$(foreach pkg, $(PTX_PACKAGES_SELECTED), $(call pkg_source,$(PTX_MAP_TO_PACKAGE_$(pkg))))

# vim: syntax=make

