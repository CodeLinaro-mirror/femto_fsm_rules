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
LKSCTP_TOOLS_VERSION        := 1.0.16
LKSCTP_TOOLS_PREFIX         := lksctp-tools
LKSCTP_TOOLS_MD5            := 708bb0b5a6806ad6e8d13c55b067518e
LKSCTP_TOOLS                := $(LKSCTP_TOOLS_PREFIX)-$(LKSCTP_TOOLS_VERSION)
LKSCTP_TOOLS_SUFFIX         := tar.gz
LKSCTP_TOOLS_URL            := http://sourceforge.net/projects/lksctp/files/lksctp-tools/$(LKSCTP_TOOLS).$(LKSCTP_TOOLS_SUFFIX)
LKSCTP_TOOLS_SOURCE         := $(SRCDIR)/$(LKSCTP_TOOLS).$(LKSCTP_TOOLS_SUFFIX)
LKSCTP_TOOLS_DIR            := $(BUILDDIR)/$(LKSCTP_TOOLS)

# Run bootstrap to generate configure script during extract.post stage which
# is where ptxdist usually apply patches and run autogen.
$(STATEDIR)/lksctp-tools.extract.post:
	@$(call targetinfo)
	cd $(LKSCTP_TOOLS_DIR) && \
		$(CROSS_ENV) PATH=$(CROSS_PATH) ./bootstrap
	@$(call touch)

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------

LKSCTP_TOOLS_PATH := PATH=$(CROSS_PATH)
LKSCTP_TOOLS_ENV  := $(CROSS_ENV) CFLAGS="$(CROSS_CFLAGS) -D_DEFAULT_SOURCE"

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
