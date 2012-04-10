#
# See CREDITS for details about who has contributed to this project.
#
# For further information about the PTXdist project and license conditions
# see the README file.

#
# We provide this package
#
PACKAGES-$(PTXCONF_LIBXMLRPC) += libxmlrpc

#
# Paths and names
#
LIBXMLRPC_VERSION	:= 0.7
LIBXMLRPC		:= xmlrpc-$(LIBXMLRPC_VERSION)
LIBXMLRPC_SRCDIR	:= $(PTXDIST_WORKSPACE)/../opensource/libxmlrpc
LIBXMLRPC_URL		:= file://$(LIBXMLRPC_SRCDIR)
LIBXMLRPC_DIR		:= $(BUILDDIR)/$(LIBXMLRPC)
LIBXMLRPC_PATH		:= PATH=$(CROSS_PATH)
LIBXMLRPC_ENV 		:= $(CROSS_ENV)

LIBXMLRPC_MAKEVARS += -C $(LIBXMLRPC_DIR)
LIBXMLRPC_MAKEVARS += -f $(LIBXMLRPC_SRCDIR)/Makefile
LIBXMLRPC_MAKEVARS += SRCDIR=$(LIBXMLRPC_SRCDIR)
LIBXMLRPC_MAKEVARS += OBJDIR=$(LIBXMLRPC_DIR)


# ----------------------------------------------------------------------------
# Get
# ----------------------------------------------------------------------------

$(LIBXMLRPC_SOURCE):
	@$(call targetinfo, $@)
	@$(call touch, $@)


# ----------------------------------------------------------------------------
# Extract
# ----------------------------------------------------------------------------

$(STATEDIR)/libxmlrpc.extract:
	@$(call targetinfo, $@)
	@mkdir -p $(LIBXMLRPC_DIR)
	@$(call extract, LIBXMLRPC)
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------

$(STATEDIR)/libxmlrpc.prepare:
	@$(call targetinfo, $@)
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------

$(STATEDIR)/libxmlrpc.compile:
	@$(call targetinfo, $@)
	$(LIBXMLRPC_ENV) $(LIBXMLRPC_PATH) $(MAKE) $(LIBXMLRPC_MAKEVARS)
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Install
# ----------------------------------------------------------------------------

$(STATEDIR)/libxmlrpc.install:
	@$(call targetinfo, $@)

# hdrs
	@mkdir -p $(PTXCONF_SYSROOT_TARGET)/usr/include/xmlrpc
	@cp -f $(LIBXMLRPC_SRCDIR)/src/*.h $(PTXCONF_SYSROOT_TARGET)/usr/include/xmlrpc

# lib
	@cp -f $(LIBXMLRPC_DIR)/libxmlrpc.so.$(LIBXMLRPC_VERSION) $(PTXCONF_SYSROOT_TARGET)/usr/lib/libxmlrpc.so

	@$(call touch, $@)


# ----------------------------------------------------------------------------
# Target-Install
# ----------------------------------------------------------------------------

$(STATEDIR)/libxmlrpc.targetinstall:
	@$(call targetinfo)

	@$(call install_init, libxmlrpc)
	@$(call install_fixup, libxmlrpc,PACKAGE,libxmlrpc)
	@$(call install_fixup, libxmlrpc,PRIORITY,optional)
	@$(call install_fixup, libxmlrpc,VERSION,$(LIBXMLRPC_VERSION))
	@$(call install_fixup, libxmlrpc,SECTION,base)
	@$(call install_fixup, libxmlrpc,AUTHOR,missing)
	@$(call install_fixup, libxmlrpc,DEPENDS,)
	@$(call install_fixup, libxmlrpc,DESCRIPTION,missing)

	@$(call install_copy, libxmlrpc, 0, 0, 0644, $(LIBXMLRPC_DIR)/libxmlrpc.so.$(LIBXMLRPC_VERSION), /usr/lib/libxmlrpc.so.$(LIBXMLRPC_VERSION), y)
	@$(call install_link, libxmlrpc, libxmlrpc.so.$(LIBXMLRPC_VERSION), /usr/lib/libxmlrpc.so.0)
	@$(call install_link, libxmlrpc, libxmlrpc.so.$(LIBXMLRPC_VERSION), /usr/lib/libxmlrpc.so)

	@$(call install_finish, libxmlrpc)

	@$(call touch)

# ----------------------------------------------------------------------------
# Clean
# ----------------------------------------------------------------------------

libxmlrpc_clean:
	rm -rf $(STATEDIR)/libxmlrpc.*
	rm -rf $(PKGDIR)/libxmlrpc_*
	rm -rf $(LIBXMLRPC_DIR)

# vim: syntax=make
