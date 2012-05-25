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
MONGOOSE_VERSION        := 3.0
MONGOOSE_PREFIX         := mongoose
MONGOOSE                := $(MONGOOSE_PREFIX)-$(MONGOOSE_VERSION)
MONGOOSE_SUFFIX         := tgz
MONGOOSE_URL            := http://mongoose.googlecode.com/files/$(MONGOOSE).$(MONGOOSE_SUFFIX)
MONGOOSE_SOURCE         := $(SRCDIR)/$(MONGOOSE).$(MONGOOSE_SUFFIX)
MONGOOSE_DIR            := $(BUILDDIR)/$(MONGOOSE)
MONGOOSE_ARCH           := linux

MONGOOSE_SOURCE1        := $(PTXDIST_WORKSPACE)/../source/oam/$(MONGOOSE_PREFIX).init
MONGOOSE_SOURCE2        := $(PTXDIST_WORKSPACE)/../source/oam/$(MONGOOSE_PREFIX).check
MONGOOSE_SOURCE3        := $(PTXDIST_WORKSPACE)/../source/oam/index.html


# ----------------------------------------------------------------------------
# Get
# ----------------------------------------------------------------------------

$(MONGOOSE_SOURCE):
	@$(call targetinfo)
	@$(call get, MONGOOSE)

# ----------------------------------------------------------------------------
# Extract
# ----------------------------------------------------------------------------
$(STATEDIR)/mongoose.extract:
	@$(call targetinfo)
	@$(call clean, $(MONGOOSE_DIR))
	mkdir -p $(MONGOOSE_DIR)
	tar -C $(MONGOOSE_DIR) -xvf $(MONGOOSE_SOURCE)
	@$(call patchin, MONGOOSE)
	@$(call touch)

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------
MONGOOSE_PATH	:= PATH=$(CROSS_PATH)
MONGOOSE_ENV 	:= $(CROSS_ENV)


#
# autoconf
#
MONGOOSE_AUTOCONF := $(CROSS_AUTOCONF_USR)

$(STATEDIR)/mongoose.prepare:
	@$(call targetinfo, $@)
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------

$(STATEDIR)/mongoose.compile:
	@$(call targetinfo, $@)
	cd $(MONGOOSE_DIR)/$(MONGOOSE_PREFIX) && \
	$(MONGOOSE_PATH) $(MONGOOSE_ENV) $(MAKE) $(MONGOOSE_ARCH) $(PARALLELMFLAGS)
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Install
# ----------------------------------------------------------------------------

$(STATEDIR)/mongoose.install:
	@$(call targetinfo)
	@cp -f $(MONGOOSE_DIR)/$(MONGOOSE_PREFIX)/mongoose.h $(PTXCONF_SYSROOT_TARGET)/usr/include
	@cp -f $(MONGOOSE_DIR)/$(MONGOOSE_PREFIX)/_mongoose.so \
		$(PTXCONF_SYSROOT_TARGET)/usr/lib/libmongoose.so.$(MONGOOSE_VERSION)
	@ln -s $(PTXCONF_SYSROOT_TARGET)/usr/lib/libmongoose.so.$(MONGOOSE_VERSION) \
		$(PTXCONF_SYSROOT_TARGET)/usr/lib/libmongoose.so.3
	@ln -s $(PTXCONF_SYSROOT_TARGET)/usr/lib/libmongoose.so.3 \
		$(PTXCONF_SYSROOT_TARGET)/usr/lib/libmongoose.so
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Target-Install
# ----------------------------------------------------------------------------

$(STATEDIR)/mongoose.targetinstall:
	@$(call targetinfo, $@)

	@$(call install_init, mongoose)
	@$(call install_fixup, mongoose,PACKAGE,mongoose)
	@$(call install_fixup, mongoose,PRIORITY,optional)
	@$(call install_fixup, mongoose,VERSION,$(MONGOOSE_VERSION))
	@$(call install_fixup, mongoose,SECTION,base)
	@$(call install_fixup, mongoose,AUTHOR,"code.google.com")
	@$(call install_fixup, mongoose,DEPENDS,)
	@$(call install_fixup, mongoose,DESCRIPTION,"Web server sofware")

	@$(call install_copy, mongoose, 0, 0, 0644, \
		$(MONGOOSE_DIR)/$(MONGOOSE_PREFIX)/_mongoose.so,  \
		/usr/lib/libmongoose.so.$(MONGOOSE_VERSION), y)

	@$(call install_link, mongoose, libmongoose.so.$(MONGOOSE_VERSION), /usr/lib/libmongoose.so.3)
	@$(call install_link, mongoose, libmongoose.so.$(MONGOOSE_VERSION), /usr/lib/libmongoose.so)


	@$(call install_finish, mongoose)

	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Clean
# ----------------------------------------------------------------------------

mongoose_clean:
	rm -rf $(STATEDIR)/mongoose.*
	rm -rf $(PKGDIR)/mongoose_*
	rm -rf $(MONGOOSE_DIR)

# vim: syntax=make
