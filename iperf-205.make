# -*-makefile-*-
#
# Copyright (C) 2007 by Sascha Hauer
#
# See CREDITS for details about who has contributed to this project.
#
# For further information about the PTXdist project and license conditions
# see the README file.
#

#
# We provide this package
#
PACKAGES-$(PTXCONF_IPERF_2_0_5) += iperf-205

#
# Paths and names
#
IPERF_2_0_5_VERSION	:= 2.0.5
IPERF_2_0_5_MD5	:= 44b5536b67719f4250faed632a3cd016
IPERF_2_0_5		:= iperf-$(IPERF_2_0_5_VERSION)
IPERF_2_0_5_SUFFIX	:= tar.gz
IPERF_2_0_5_URL	:= $(call ptx/mirror, SF, iperf/$(IPERF_2_0_5).$(IPERF_2_0_5_SUFFIX))
IPERF_2_0_5_SOURCE	:= $(SRCDIR)/$(IPERF_2_0_5).$(IPERF_2_0_5_SUFFIX)
IPERF_2_0_5_DIR	:= $(BUILDDIR)/$(IPERF_2_0_5)
IPERF_2_0_5_LICENSE	:= BSD

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------

IPERF_2_0_5_PATH	:= PATH=$(CROSS_PATH)
IPERF_2_0_5_ENV 	:= $(CROSS_ENV)

#
# autoconf
#
IPERF_2_0_5_AUTOCONF := \
	$(CROSS_AUTOCONF_USR) \
	$(GLOBAL_IPV6_OPTION)

# ----------------------------------------------------------------------------
# Target-Install
# ----------------------------------------------------------------------------

$(STATEDIR)/iperf-205.targetinstall:
	@$(call targetinfo)

	@$(call install_init, iperf-205)
	@$(call install_fixup, iperf-205,PRIORITY,optional)
	@$(call install_fixup, iperf-205,SECTION,base)
	@$(call install_fixup, iperf-205,AUTHOR,"Robert Schwebel <r.schwebel@pengutronix.de>")
	@$(call install_fixup, iperf-205,DESCRIPTION,missing)
	@$(call install_copy, iperf-205, 0, 0, 0755, $(IPERF_2_0_5_DIR)/src/iperf, /usr/bin/iperf-205)
	@$(call install_finish, iperf-205)

	@$(call touch)
