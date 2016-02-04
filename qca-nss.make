#
# See CREDITS for details about who has contributed to this project.
#
# For further information about the PTXdist project and license conditions
# see the README file.
#

#
# We provide this package
#
PACKAGES-$(PTXCONF_QCA_NSS) += qca-nss

#
# Paths and names
#
QCA_NSS_VERSION	:= 1.1.3
QCA_BUILD_DIR	:= $(BUILDDIR)/qca
QCA_SOURCE_DIR	:= $(PTXDIST_WORKSPACE)/../opensource/qca
QCA_SYM_DIR	:= $(BUILDDIR)/qca/symvers

MODULE_BUILD_HEADERS_PATH := $(PTXDIST_PLATFORMDIR)/build-target/kernel
KERNELRELEASE = $(shell cat $(BUILDDIR)/kernel/include/config/kernel.release 2> /dev/null)
MODULES_TARGET_PATH = $(PTXCONF_SYSROOT_TARGET)/lib/modules/$(KERNELRELEASE)
MODULES_INSTALL_PATH = /lib/modules/$(KERNELRELEASE)/kernel/drivers

USER_INCLUDE_PATH=$(PTXDIST_PLATFORMDIR)/sysroot-target/usr/include

HDR_INSTALL:=$(PTXDIST_WORKSPACE)/../opensource/kernel/scripts/headers_install.sh

MAKEARCH:= $(MAKE) ARCH=$(PTXCONF_KERNEL_ARCH_STRING) SRCARCH=$(PTXCONF_KERNEL_ARCH_STRING) CROSS_COMPILE=$(PTXCONF_COMPILER_PREFIX)
UNIFDEF_PATH=$(MODULE_BUILD_HEADERS_PATH)/scripts

export $(QCA_NSS_VERSION)

HDR_EXPORTS  = nss_crypto_if.h
HDR_EXPORTS +=  nss_cmn.h
HDR_EXPORTS +=  nss_crypto.h
HDR_EXPORTS +=  nss_ipsecmgr.h
HDR_EXPORTS +=  nss_ipv4.h

# ----------------------------------------------------------------------------
# Get
# ----------------------------------------------------------------------------

$(STATEDIR)/qca-nss.get:
	@$(call targetinfo, $@)
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# qca helper functions
# ----------------------------------------------------------------------------

define qca_fix_makefile
	cp -rf $(QCA_SOURCE_DIR)/$(strip $(1))/Makefile.fsm $(QCA_BUILD_DIR)/$(strip $(1))/Makefile
endef

define qca_export_headers
	cp $(QCA_SOURCE_DIR)/$(strip $(1))/*.h $(PTXCONF_SYSROOT_TARGET)/include
endef

define qca_kmod_compile
	cd $(QCA_BUILD_DIR)/$(strip $(1)) &&	\
	if [ -d $(QCA_SYM_DIR) ]; then \
		cp $(QCA_SYM_DIR)/Module.symvers . ;\
	fi ;\
	$(MAKEARCH) -C $(MODULE_BUILD_HEADERS_PATH) M=`pwd` modules ;\
	if [ ! -d $(QCA_SYM_DIR) ]; then \
		mkdir $(QCA_SYM_DIR) ;\
	fi ;\
	cp -f Module.symvers $(QCA_SYM_DIR)/. ;
endef

define qca_kmod_strip
	$(PTXCONF_COMPILER_PREFIX)strip --strip-debug -o $(MODULES_TARGET_PATH)/$(strip $(1)) $(QCA_BUILD_DIR)/$(strip $(2))/$(strip $(1))
endef

define qca_kmod_install
	$(call install_copy, qca-nss, 0, 0, 0644, $(MODULES_TARGET_PATH)/$(strip $(1)), $(MODULES_INSTALL_PATH)/$(strip $(1)), n)
endef

define qca_header_install
	cd $(MODULE_BUILD_HEADERS_PATH) && \
	sh $(HDR_INSTALL) $(PTXCONF_SYSROOT_TARGET)/usr/include  $(PTXCONF_SYSROOT_TARGET)/include $(ARCH) $(HDR_EXPORTS);
endef

# ----------------------------------------------------------------------------
# Extract
# ----------------------------------------------------------------------------

$(STATEDIR)/qca-nss.extract:
	@$(call targetinfo, $@)

	mkdir -p $(QCA_BUILD_DIR)
	cp -rf $(QCA_SOURCE_DIR)/* $(QCA_BUILD_DIR)/.

	@$(call qca_fix_makefile, qca-nss-drv)
	@$(call qca_fix_makefile, qca-nss-clients)

	@$(call qca_export_headers, qca-nss-gmac/ipq806x/exports)
	@$(call qca_export_headers, qca-nss-drv/exports)
	@$(call qca_export_headers, qca-nss-crypto/include)
	@$(call qca_export_headers, qca-nss-clients/netlink/include)

	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------

$(STATEDIR)/qca-nss.prepare:
	@$(call targetinfo, $@)
	@$(call touch, $@)


# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------
$(STATEDIR)/qca-nss.compile:
	@$(call targetinfo)

	@$(call qca_kmod_compile, qca-nss-gmac)
	@$(call qca_kmod_compile, qca-nss-drv)
	@$(call qca_kmod_compile, qca-nss-crypto)
	@$(call qca_kmod_compile, qca-nss-clients)

	@$(call qca_header_install)
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Install
# ----------------------------------------------------------------------------
$(STATEDIR)/qca-nss.install:
	@$(call targetinfo)

	mkdir -p $(MODULES_TARGET_PATH)/kernel

	@$(call qca_kmod_strip, qca-nss-gmac.ko, qca-nss-gmac/ipq806x)
	@$(call qca_kmod_strip, qca-nss-drv.ko, qca-nss-drv)
	@$(call qca_kmod_strip, qca-nss-crypto.ko, qca-nss-crypto/src)
	@$(call qca_kmod_strip, qca-nss-crypto-tool.ko, qca-nss-crypto/tool)
	@$(call qca_kmod_strip, qca-nss-netlink.ko, qca-nss-clients/netlink)
	@$(call qca_kmod_strip, qca-nss-ipsecmgr.ko, qca-nss-clients/ipsecmgr)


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

	@$(call qca_kmod_install, qca-nss-gmac.ko)
	@$(call qca_kmod_install, qca-nss-drv.ko)
	@$(call qca_kmod_install, qca-nss-crypto.ko)
	@$(call qca_kmod_install, qca-nss-crypto-tool.ko)
	@$(call qca_kmod_install, qca-nss-netlink.ko)
	@$(call qca_kmod_install, qca-nss-ipsecmgr.ko)

	@$(call install_finish, qca-nss)
	@$(call touch)

# ----------------------------------------------------------------------------
# Clean
# ----------------------------------------------------------------------------

qca-nss_clean:
	rm -rf $(STATEDIR)/qca-nss.*
	rm -rf $(PKGDIR)/*qca-nss*
	rm -rf $(QCA_BUILD_DIR)/qca-nss-gmac
	rm -rf $(QCA_BUILD_DIR)/qca-nss-crypto
	rm -rf $(QCA_BUILD_DIR)/qca-nss-drv
	rm -rf $(QCA_BUILD_DIR)/qca-nss-clients
	rm -rf $(QCA_SYM_DIR)
# vim: syntax=make
