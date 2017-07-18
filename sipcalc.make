#
# We provide this package
#
PACKAGES-$(PTXCONF_SIPCALC) += sipcalc

#
# Paths and names
#
SIPCALC_VERSION := 1.1.6
SIPCALC_MD5     := 663eb0a2f00ef39b64e8a7a9f79d10c7
SIPCALC_PREFIX  := sipcalc
SIPCALC         := $(SIPCALC_PREFIX)-$(SIPCALC_VERSION)
SIPCALC_SUFFIX  := zip
SIPCALC_URL     := https://github.com/sii/$(SIPCALC_PREFIX)/archive/master.$(SIPCALC_SUFFIX)
SIPCALC_SOURCE  := $(SRCDIR)/$(SIPCALC).$(SIPCALC_SUFFIX)
SIPCALC_DIR     := $(BUILDDIR)/$(SIPCALC)
SIPCALC_LICENSE := BSD

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------

SIPCALC_PATH = PATH=$(CROSS_PATH)
SIPCALC_MAKE_ENV = $(CROSS_ENV)

# ----------------------------------------------------------------------------
# Target-Install
# ----------------------------------------------------------------------------

$(STATEDIR)/sipcalc.targetinstall:
	@$(call targetinfo)
	@$(call install_init, sipcalc)
	@$(call install_fixup, sipcalc,PRIORITY,optional)
	@$(call install_fixup, sipcalc,SECTION,base)
	@$(call install_fixup, sipcalc,AUTHOR,"")
	@$(call install_fixup, sipcalc,DESCRIPTION,missing)
	@$(call install_copy, sipcalc, 0, 0, 0755, $(SIPCALC_DIR)/src/sipcalc, \
		/usr/bin/sipcalc)
	@$(call install_finish, sipcalc)
	@$(call touch)

# vim: syntax=make
