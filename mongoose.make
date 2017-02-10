#
# See CREDITS for details about who has contributed to this project.
#
# For further information about the PTXdist project and license conditions
# see the README file.
#

#
# We provide this package
#
PACKAGES-$(PTXCONF_MONGOOSE) += mongoose

#
# Paths and names
#
MONGOOSE_VERSION        := 5.3
MONGOOSE_MD5            := f5256ccc576ee416fc16f50cc900c8a3
MONGOOSE_VER_MAJOR      := $(word 1,$(subst ., ,$(MONGOOSE_VERSION)))
MONGOOSE_VER_MINOR      := $(word 2,$(subst ., ,$(MONGOOSE_VERSION)))

MONGOOSE_PREFIX         := mongoose
MONGOOSE                := $(MONGOOSE_PREFIX)-$(MONGOOSE_VERSION)
MONGOOSE_SUFFIX         := tar.gz
MONGOOSE_URL            := https://github.com/cesanta/$(MONGOOSE_PREFIX)/archive/$(MONGOOSE_VERSION).$(MONGOOSE_SUFFIX)
MONGOOSE_SOURCE         := $(SRCDIR)/$(MONGOOSE).$(MONGOOSE_SUFFIX)
MONGOOSE_DIR            := $(BUILDDIR)/$(MONGOOSE)


# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------
MONGOOSE_PATH	:= PATH=$(CROSS_PATH)
MONGOOSE_ENV 	:= $(CROSS_ENV)

#
# autoconf
#
MONGOOSE_AUTOCONF := NO

$(STATEDIR)/mongoose.prepare:
	@$(call targetinfo)
	@$(call touch)

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------

$(STATEDIR)/mongoose.compile:
	@$(call targetinfo)
	cd $(MONGOOSE_DIR) && \
		$(MONGOOSE_PATH) $(MONGOOSE_ENV) $(CROSS_CC) -shared -fPIC \
			-Wl,-soname,lib$(MONGOOSE_PREFIX).so.$(MONGOOSE_VER_MAJOR) \
			-o lib$(MONGOOSE_PREFIX).so.$(MONGOOSE_VERSION) \
			-DMONGOOSE_NO_AUTH -DMONGOOSE_NO_CGI -DMONGOOSE_NO_DAV \
			-DMONGOOSE_NO_DIRECTORY_LISTING -DMONGOOSE_NO_LOGGING \
			-DMONGOOSE_NO_SSI -DNS_ENABLE_IPV6 \
			-Wall -Wpedantic -ldl -lpthread mongoose.c
	@$(call touch)

# ----------------------------------------------------------------------------
# Install
# ----------------------------------------------------------------------------

$(STATEDIR)/mongoose.install:
	@$(call targetinfo)
	@mkdir -p $(MONGOOSE_PKGDIR)/usr/include $(MONGOOSE_PKGDIR)/usr/lib
	@cp -f $(MONGOOSE_DIR)/mongoose.h $(MONGOOSE_PKGDIR)/usr/include
	@cp -f $(MONGOOSE_DIR)/lib$(MONGOOSE_PREFIX).so.$(MONGOOSE_VERSION) \
		$(MONGOOSE_PKGDIR)/usr/lib
	@ln -sf lib$(MONGOOSE_PREFIX).so.$(MONGOOSE_VERSION) \
		$(MONGOOSE_PKGDIR)/usr/lib/lib$(MONGOOSE_PREFIX).so.$(MONGOOSE_VER_MAJOR)
	@ln -sf lib$(MONGOOSE_PREFIX).so.$(MONGOOSE_VER_MAJOR) \
		$(MONGOOSE_PKGDIR)/usr/lib/lib$(MONGOOSE_PREFIX).so
	@$(call touch)

# ----------------------------------------------------------------------------
# Target-Install
# ----------------------------------------------------------------------------

$(STATEDIR)/mongoose.targetinstall:
	@$(call targetinfo)

	@$(call install_init, mongoose)
	@$(call install_fixup, mongoose,PACKAGE,mongoose)
	@$(call install_fixup, mongoose,PRIORITY,optional)
	@$(call install_fixup, mongoose,VERSION,$(MONGOOSE_VERSION))
	@$(call install_fixup, mongoose,SECTION,base)
	@$(call install_fixup, mongoose,AUTHOR,"code.google.com")
	@$(call install_fixup, mongoose,DEPENDS,)
	@$(call install_fixup, mongoose,DESCRIPTION,"Web server software")

	@$(call install_lib, mongoose, 0, 0, 0644, libmongoose)

	@$(call install_finish, mongoose)

	@$(call touch)

# vim: syntax=make
