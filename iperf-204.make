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
PACKAGES-$(PTXCONF_IPERF_2_0_4) += iperf-204

#
# Paths and names
#
IPERF_2_0_4_VERSION := 2.0.4
IPERF_2_0_4_MD5     := 8c5bc14cc2ea55f18f22afe3c23e3dcb
IPERF_2_0_4         := iperf-$(IPERF_2_0_4_VERSION)
IPERF_2_0_4_SUFFIX  := tar.gz
IPERF_2_0_4_URL     := $(call ptx/mirror, SF, iperf/$(IPERF_2_0_4).$(IPERF_2_0_4_SUFFIX))
IPERF_2_0_4_SOURCE  := $(SRCDIR)/$(IPERF_2_0_4).$(IPERF_2_0_4_SUFFIX)
IPERF_2_0_4_DIR     := $(BUILDDIR)/$(IPERF_2_0_4)
IPERF_2_0_4_LICENSE := BSD

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------

IPERF_2_0_4_PATH := PATH=$(CROSS_PATH)
IPERF_2_0_4_ENV  := $(CROSS_ENV)

#
# autoconf
#
IPERF_2_0_4_AUTOCONF := \
	$(CROSS_AUTOCONF_USR) \
	$(GLOBAL_IPV6_OPTION)

# ----------------------------------------------------------------------------
# Target-Install
# ----------------------------------------------------------------------------

$(STATEDIR)/iperf-204.targetinstall:
	@$(call targetinfo)

	@$(call install_init, iperf-204)
	@$(call install_fixup, iperf-204,PRIORITY,optional)
	@$(call install_fixup, iperf-204,SECTION,base)
	@$(call install_fixup, iperf-204,AUTHOR,"Robert Schwebel <r.schwebel@pengutronix.de>")
	@$(call install_fixup, iperf-204,DESCRIPTION,missing)

	@$(call install_copy, iperf-204, 0, 0, 0755, \
		$(IPERF_2_0_4_PKGDIR)/usr/bin/iperf, /usr/bin/$(IPERF_2_0_4))

	@$(call install_link, iperf-204, iperf, /usr/bin/$(IPERF))

	@$(call install_finish, iperf-204)

	@$(call touch)

# vim: syntax=make
