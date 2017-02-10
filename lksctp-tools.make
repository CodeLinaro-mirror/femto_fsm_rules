# -*-makefile-*-
# See CREDITS for details about who has contributed to this project.
#
# For further information about the PTXdist project and license conditions
# see the README file.
#

#
# We provide this package
#
PACKAGES-$(PTXCONF_LKSCTP_TOOLS) += lksctp-tools

#
# Paths and names
#
LKSCTP_TOOLS_VERSION        := 1.0.17
LKSCTP_TOOLS_PREFIX         := lksctp-tools
LKSCTP_TOOLS_MD5            := 68e9b8fa4d4e331029b247b72d46d7a5
LKSCTP_TOOLS                := $(LKSCTP_TOOLS_PREFIX)-$(LKSCTP_TOOLS_VERSION)
LKSCTP_TOOLS_SUFFIX         := tar.gz
LKSCTP_TOOLS_URL            := $(call ptx/mirror, SF, lksctp/$(LKSCTP_TOOLS).$(LKSCTP_TOOLS_SUFFIX))
LKSCTP_TOOLS_SOURCE         := $(SRCDIR)/$(LKSCTP_TOOLS).$(LKSCTP_TOOLS_SUFFIX)
LKSCTP_TOOLS_DIR            := $(BUILDDIR)/$(LKSCTP_TOOLS)
LKSCTP_TOOLS_LICENSE        := GPL-2.0

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------

LKSCTP_TOOLS_PATH := PATH=$(CROSS_PATH)
LKSCTP_TOOLS_ENV  := \
	$(CROSS_ENV) \
	CFLAGS="$(CROSS_CFLAGS) -D_DEFAULT_SOURCE"

# ----------------------------------------------------------------------------
# Target-Install
# ----------------------------------------------------------------------------

$(STATEDIR)/lksctp-tools.targetinstall:
	@$(call targetinfo)

	@$(call install_init, lksctp-tools)
	@$(call install_fixup, lksctp-tools,PRIORITY,optional)
	@$(call install_fixup, lksctp-tools,SECTION,base)
	@$(call install_fixup, lksctp-tools,AUTHOR,"http://lksctp.sourceforge.net/")
	@$(call install_fixup, lksctp-tools,DESCRIPTION,missing)

	@$(call install_lib, lksctp-tools, 0, 0, 0644, libsctp)

	@$(call install_finish, lksctp-tools)
	@$(call touch)

# vim: syntax=make
