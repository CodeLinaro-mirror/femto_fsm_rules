#!/usr/bin/make
#
# We provide this package
#
PACKAGES-$(PTXCONF_QCA_NSS) += qca-nss

#
# Paths and names
#
QCA_NSS_VERSION := 1.1.3
QCA_NSS         := qca-nss-$(QCA_NSS_VERSION)
QCA_NSS_SRCDIR  := $(PTXDIST_WORKSPACE)/../opensource/qca
QCA_NSS_URL     := lndir://$(QCA_NSS_SRCDIR)
QCA_NSS_DIR     := $(BUILDDIR)/$(QCA_NSS)

# Can not use := since KERNEL_* variables may not necessarily resolve now
QCA_NSS_PATH = $(KERNEL_PATH)
QCA_NSS_ENV  = $(KERNEL_ENV)

QCA_NSS_MAKEVARS = \
	$(KERNEL_MAKEVARS) \
	-C $(KERNEL_SRCDIR) M=`pwd` \
	INSTALL_MOD_PATH=$(QCA_NSS_PKGDIR) \
	INSTALL_MOD_DIR=qca

QCA_NSS_HEADERS_INSTALL_DIR  = $(QCA_NSS_PKGDIR)/kernel-headers/include/qca
QCA_NSS_HEADERS_INSTALL_TOOL = sh $(KERNEL_SRCDIR)/scripts/headers_install.sh

QCA_NSS_MODULES_DIRS := \
	qca-nss-gmac \
	qca-nss-drv \
	qca-nss-crypto \
	qca-nss-clients

QCA_NSS_INCLUDE_DIRS := \
	qca-nss-gmac/ipq806x/exports \
	qca-nss-drv/exports \
	qca-nss-crypto/v1.0/include \
	qca-nss-clients/netlink/include

# Define a newline character
define qca/nl


endef

#
# Use Makefile.fsm if present by creating 'Makefile' symlink to it
#
# $1: module directory name. See QCA_NSS_MODULES_DIRS.
#
qca/fix_makefile = \
	[ ! -e "$(QCA_NSS_DIR)/$(strip $(1))/Makefile.fsm" ] || \
		ln -sfT Makefile.fsm "$(QCA_NSS_DIR)/$(strip $(1))/Makefile"

#
# Install driver headers for userspace consumption after processing through
# kernel's headers_install.sh.
#
# $1: all *.h files from this directory is installed to sysroot via
#     headers_install.sh
#
qca/headers_install = \
	cd $(KERNEL_HEADER_DIR) && \
		$(QCA_NSS_HEADERS_INSTALL_TOOL) $(QCA_NSS_HEADERS_INSTALL_DIR) \
			"$(QCA_NSS_DIR)/$(strip $(1))" \
			$(notdir $(wildcard $(QCA_NSS_DIR)/$(strip $(1))/*.h))

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------

$(STATEDIR)/qca-nss.prepare:
	@$(call targetinfo)

	$(foreach mod, $(QCA_NSS_MODULES_DIRS), \
		$(call qca/fix_makefile, $(mod)) $(qca/nl))

	@rm -f $(QCA_NSS_DIR)/Makefile
	@$(foreach moddir, $(QCA_NSS_MODULES_DIRS), \
		echo "obj-y += $(moddir)/" >> $(QCA_NSS_DIR)/Makefile $(qca/nl))

	@$(foreach incdir, $(QCA_NSS_INCLUDE_DIRS), \
		echo "subdir-ccflags-y += -I$(QCA_NSS_DIR)/$(incdir)" >> $(QCA_NSS_DIR)/Makefile $(qca/nl))

	@$(call touch)

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------
$(STATEDIR)/qca-nss.compile:
	@$(call targetinfo)

	@cd $(QCA_NSS_DIR) && \
		$(QCA_NSS_PATH) $(QCA_NSS_ENV) $(MAKE) $(QCA_NSS_MAKEVARS) \
			modules

	@$(call touch)

# ----------------------------------------------------------------------------
# Install
# ----------------------------------------------------------------------------
$(STATEDIR)/qca-nss.install:
	@$(call targetinfo)

	@cd $(QCA_NSS_DIR) && \
		$(QCA_NSS_PATH) $(QCA_NSS_ENV) $(MAKE) $(QCA_NSS_MAKEVARS) \
			modules_install

	@mkdir -p $(QCA_NSS_HEADERS_INSTALL_DIR)
	@$(foreach incdir, $(QCA_NSS_INCLUDE_DIRS), \
		$(call qca/headers_install, $(incdir))  $(qca/nl))

	@$(call touch)

# ----------------------------------------------------------------------------
# Target-Install
# ----------------------------------------------------------------------------
$(STATEDIR)/qca-nss.targetinstall:
	@$(call targetinfo)

	@$(call install_init, qca-nss)
	@$(call install_fixup, qca-nss, PACKAGE, qca-nss)
	@$(call install_fixup, qca-nss, PRIORITY, optional)
	@$(call install_fixup, qca-nss, VERSION, $(QCA_NSS_VERSION))
	@$(call install_fixup, qca-nss, SECTION, base)
	@$(call install_fixup, qca-nss, AUTHOR, "")
	@$(call install_fixup, qca-nss, DEPENDS,)
	@$(call install_fixup, qca-nss, DESCRIPTION, missing)

	@$(call install_glob, qca-nss, 0, 0, -, /lib/modules, *.ko,, k)

	@$(call install_finish, qca-nss)
	@$(call touch)

# vim: syntax=make
