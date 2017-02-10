#
# See CREDITS for details about who has contributed to this project.
#
# For further information about the PTXdist project and license conditions
# see the README file.
#

#
# We provide this package
#
PACKAGES-$(PTXCONF_LIBRELP) += librelp

#
# Paths and names
#
LIBRELP_VERSION	:= 1.2.12
LIBRELP		:= librelp-$(LIBRELP_VERSION)
LIBRELP_SUFFIX	:= tar.gz
LIBRELP_URL	:= http://download.rsyslog.com/librelp/$(LIBRELP).$(LIBRELP_SUFFIX)
LIBRELP_SOURCE	:= $(SRCDIR)/$(LIBRELP).$(LIBRELP_SUFFIX)
LIBRELP_DIR	:= $(BUILDDIR)/$(LIBRELP)

LIBRELP_CONF_OPT := \
	$(CROSS_AUTOCONF_USR) \
	--disable-tls

# ----------------------------------------------------------------------------
# Target-Install
# ----------------------------------------------------------------------------

$(STATEDIR)/librelp.targetinstall:
	@$(call targetinfo)

	@$(call install_init, librelp)
	@$(call install_fixup, librelp,PACKAGE,librelp)
	@$(call install_fixup, librelp,PRIORITY,optional)
	@$(call install_fixup, librelp,VERSION,$(LIBRELP_VERSION))
	@$(call install_fixup, librelp,SECTION,base)
	@$(call install_fixup, librelp,AUTHOR,"Rainer Gerhards <rgerhards@adiscon.com>")
	@$(call install_fixup, librelp,DEPENDS,)
	@$(call install_fixup, librelp,DESCRIPTION,"Reliable Event Logging Protocol")

	@$(call install_lib, librelp, 0, 0, 0644, librelp)

	@$(call install_finish, librelp)

	@$(call touch, $@)

# vim: syntax=make
