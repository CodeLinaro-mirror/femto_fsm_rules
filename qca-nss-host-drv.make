#
# See CREDITS for details about who has contributed to this project.
#
# For further information about the PTXdist project and license conditions
# see the README file.
#

#
# We provide this package
#
PACKAGES-$(PTXCONF_QCA_NSS_HOST_DRV) += qca-nss-host-drv

#
# Paths and names
#
QCA_NSS_HOST_DRV_VERSION            := 1.1.0
QCA_NSS_HOST_DRV                    := qca-nss-host-drv-$(QCA_NSS_HOST_DRV_VERSION)
QCA_NSS_HOST_DRV_MODULE_GMAC	   := qca-nss-gmac
QCA_NSS_HOST_DRV_MODULE_DRV	   := qca-nss-drv
QCA_NSS_HOST_DRV_MODULE_CRYPTO	   := qca-nss-crypto
QCA_NSS_HOST_DRV_MODULE_CLIENTS	   := qca-nss-clients
QCA_NSS_HOST_DRV_MODULE_USER	   := qca-nss-cfi
QCA_NSS_HOST_DRV_BIN_INSTALL_PATH   := "/sbin"
QCA_NSS_HOST_DRV_FORMAT             := tar.gz
QCA_NSS_HOST_DRV_URL                := $(PTXCONF_QCA_NSS_HOST_DRV_URL)/$(QCA_NSS_HOST_DRV).$(QCA_NSS_HOST_DRV_FORMAT)
QCA_NSS_HOST_DRV_DIR                := $(BUILDDIR)/$(QCA_NSS_HOST_DRV)
QCA_NSS_HOST_DRV_SOURCE             := $(SRCDIR)/$(QCA_NSS_HOST_DRV).$(QCA_NSS_HOST_DRV_FORMAT)

MODULE_BUILD_HEADERS_PATH := $(PTXDIST_PLATFORMDIR)/build-target/kernel

MOD_INSTALL_TEMP := $(PTXDIST_PLATFORMDIR)/root

KERNELRELEASE = $(shell cat $(BUILDDIR)/kernel/include/config/kernel.release 2> /dev/null)
MODULE_TARGET_PATH = $(PTXCONF_SYSROOT_TARGET)/lib/modules/$(KERNELRELEASE)
BIN_TARGET_PATH = $(PTXCONF_SYSROOT_TARGET)$(PTXCONF_QCOM_BIN_INSTALL_PATH)
MODULE_INSTALL_PATH = /lib/modules/$(KERNELRELEASE)


MAKEARCH:= $(MAKE) ARCH=$(PTXCONF_KERNEL_ARCH_STRING) SRCARCH=$(PTXCONF_KERNEL_ARCH_STRING) CROSS_COMPILE=$(PTXCONF_COMPILER_PREFIX)

QCA_NSS_HOST_DRV_ENV	:= $(CROSS_ENV)

QCA_NSS_HOST_DRV_BUILD_TOOLS:= \
	AR=$(PTXCONF_COMPILER_PREFIX)ar \
	LD=$(PTXCONF_COMPILER_PREFIX)ld \
	CC=$(PTXCONF_COMPILER_PREFIX)gcc

# ----------------------------------------------------------------------------
# Get
# ----------------------------------------------------------------------------

$(STATEDIR)/qca-nss-host-drv.get:
	@$(call targetinfo, $@)
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Extract
# ----------------------------------------------------------------------------

$(STATEDIR)/qca-nss-host-drv.extract:
	@$(call targetinfo, $@)
	@$(call clean, $(QCA_NSS_HOST_DRV_DIR))
ifneq ($(wildcard $(QCA_NSS_HOST_DRV_DIR)),)
	mkdir -p $(QCA_NSS_HOST_DRV_DIR)
endif
ifeq ($(wildcard $(BUILDDIR)/nss_code_source.txt),)
	tar -xvzf $(SRCDIR)/$(QCA_NSS_HOST_DRV).$(QCA_NSS_HOST_DRV_FORMAT) -C $(BUILDDIR)
endif
	cp $(BUILDDIR)/$(QCA_NSS_HOST_DRV)/$(QCA_NSS_HOST_DRV_MODULE_GMAC)/ipq806x/exports/*.h $(PTXCONF_SYSROOT_TARGET)/include
	cp $(BUILDDIR)/$(QCA_NSS_HOST_DRV)/$(QCA_NSS_HOST_DRV_MODULE_DRV)/exports/*.h $(PTXCONF_SYSROOT_TARGET)/include
	cp $(BUILDDIR)/$(QCA_NSS_HOST_DRV)/$(QCA_NSS_HOST_DRV_MODULE_CRYPTO)/include/*.h $(PTXCONF_SYSROOT_TARGET)/include
	cp $(BUILDDIR)/$(QCA_NSS_HOST_DRV)/$(QCA_NSS_HOST_DRV_MODULE_CLIENTS)/netlink/include/*.h $(PTXCONF_SYSROOT_TARGET)/include
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------

$(STATEDIR)/qca-nss-host-drv.prepare:
	@$(call targetinfo, $@)
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------
$(STATEDIR)/qca-nss-host-drv.compile:
	@$(call targetinfo)
ifdef PTXCONF_QCA_NSS_HOST_DRV
	($(foreach var,$(strip $(QCA_NSS_HOST_DRV_MAKEOPTS)),export $(var);) \
	 cd $(QCA_NSS_HOST_DRV_DIR)/$(QCA_NSS_HOST_DRV_MODULE_GMAC);     \
	 $(MAKEARCH) -C $(MODULE_BUILD_HEADERS_PATH) M=`pwd` modules;	\
	 cp $(QCA_NSS_HOST_DRV_DIR)/$(QCA_NSS_HOST_DRV_MODULE_GMAC)/Module.symvers $(QCA_NSS_HOST_DRV_DIR)/$(QCA_NSS_HOST_DRV_MODULE_DRV);	\
	 cd $(QCA_NSS_HOST_DRV_DIR)/$(QCA_NSS_HOST_DRV_MODULE_DRV);	\
	 mv Makefile Makefile.orig;      \
         cp -a Makefile.fsm Makefile;    \
         $(MAKEARCH) -C $(MODULE_BUILD_HEADERS_PATH) M=`pwd` modules;    \
         mv Makefile.orig Makefile;	\
	 cp $(QCA_NSS_HOST_DRV_DIR)/$(QCA_NSS_HOST_DRV_MODULE_DRV)/Module.symvers $(QCA_NSS_HOST_DRV_DIR)/$(QCA_NSS_HOST_DRV_MODULE_CRYPTO);	\
	 cd $(QCA_NSS_HOST_DRV_DIR)/$(QCA_NSS_HOST_DRV_MODULE_CRYPTO);	\
	 $(MAKEARCH) -C $(MODULE_BUILD_HEADERS_PATH) M=`pwd` modules;	\
	 cp $(QCA_NSS_HOST_DRV_DIR)/$(QCA_NSS_HOST_DRV_MODULE_CRYPTO)/Module.symvers $(QCA_NSS_HOST_DRV_DIR)/$(QCA_NSS_HOST_DRV_MODULE_CLIENTS);	\
	 cd $(QCA_NSS_HOST_DRV_DIR)/$(QCA_NSS_HOST_DRV_MODULE_CLIENTS);	\
	 $(MAKEARCH) -C $(MODULE_BUILD_HEADERS_PATH) M=`pwd` modules;);

endif


# ----------------------------------------------------------------------------
# Install
# ----------------------------------------------------------------------------
$(STATEDIR)/qca-nss-host-drv.install:
	@$(call targetinfo)

ifdef PTXCONF_QCA_NSS_HOST_DRV
	mkdir -p $(MODULE_TARGET_PATH)/kernel
	$(PTXCONF_COMPILER_PREFIX)strip --strip-debug -o $(MODULE_TARGET_PATH)/qca-nss-gmac.ko $(QCA_NSS_HOST_DRV_DIR)/$(QCA_NSS_HOST_DRV_MODULE_GMAC)/ipq806x/qca-nss-gmac.ko
	$(PTXCONF_COMPILER_PREFIX)strip --strip-debug -o $(MODULE_TARGET_PATH)/qca-nss-drv.ko $(QCA_NSS_HOST_DRV_DIR)/$(QCA_NSS_HOST_DRV_MODULE_DRV)/qca-nss-drv.ko
	$(PTXCONF_COMPILER_PREFIX)strip --strip-debug -o $(MODULE_TARGET_PATH)/qca-nss-ipsecmgr.ko $(QCA_NSS_HOST_DRV_DIR)/$(QCA_NSS_HOST_DRV_MODULE_CLIENTS)/nss_ipsecmgr.ko
	$(PTXCONF_COMPILER_PREFIX)strip --strip-debug -o $(MODULE_TARGET_PATH)/qca-nss-crypto.ko $(QCA_NSS_HOST_DRV_DIR)/$(QCA_NSS_HOST_DRV_MODULE_CRYPTO)/src/qca-nss-crypto.ko
	$(PTXCONF_COMPILER_PREFIX)strip --strip-debug -o $(MODULE_TARGET_PATH)/qca-nss-crypto-tool.ko $(QCA_NSS_HOST_DRV_DIR)/$(QCA_NSS_HOST_DRV_MODULE_CRYPTO)/tool/qca-nss-crypto-tool.ko
	$(PTXCONF_COMPILER_PREFIX)strip --strip-debug -o $(MODULE_TARGET_PATH)/qca-nss-netlink.ko $(QCA_NSS_HOST_DRV_DIR)/$(QCA_NSS_HOST_DRV_MODULE_CLIENTS)/netlink/qca-nss-netlink.ko
endif

	@$(call touch)

# ----------------------------------------------------------------------------
# Target-Install
# ----------------------------------------------------------------------------
$(STATEDIR)/qca-nss-host-drv.targetinstall:
	@$(call targetinfo)

	@$(call install_init, qca-nss-host-drv)
	@$(call install_fixup, qca-nss-host-drv,PACKAGE,qca-nss-host-drv)
	@$(call install_fixup, qca-nss-host-drv,PRIORITY,optional)
	@$(call install_fixup, qca-nss-host-drv,VERSION,$(QCA_NSS_HOST_DRV_VERSION))
	@$(call install_fixup, qca-nss-host-drv,SECTION,base)
	@$(call install_fixup, qca-nss-host-drv,AUTHOR,"Qualcomm")
	@$(call install_fixup, qca-nss-host-drv,DEPENDS,)
	@$(call install_fixup, qca-nss-host-drv,DESCRIPTION,missing)

ifdef PTXCONF_QCA_NSS_HOST_DRV
	$(call install_copy, qca-nss-host-drv, 0, 0, 0644, $(MODULE_TARGET_PATH)/qca-nss-gmac.ko, $(MODULE_INSTALL_PATH)/kernel/drivers/qca-nss-gmac.ko, n)
	$(call install_copy, qca-nss-host-drv, 0, 0, 0644, $(MODULE_TARGET_PATH)/qca-nss-drv.ko, $(MODULE_INSTALL_PATH)/kernel/drivers/qca-nss-drv.ko, n)
	$(call install_copy, qca-nss-host-drv, 0, 0, 0644, $(MODULE_TARGET_PATH)/qca-nss-ipsecmgr.ko, $(MODULE_INSTALL_PATH)/kernel/drivers/qca-nss-ipsecmgr.ko, n)
	$(call install_copy, qca-nss-host-drv, 0, 0, 0644, $(MODULE_TARGET_PATH)/qca-nss-crypto.ko, $(MODULE_INSTALL_PATH)/kernel/drivers/qca-nss-crypto.ko, n)
	$(call install_copy, qca-nss-host-drv, 0, 0, 0644, $(MODULE_TARGET_PATH)/qca-nss-crypto-tool.ko, $(MODULE_INSTALL_PATH)/kernel/drivers/qca-nss-crypto-tool.ko, n)
	$(call install_copy, qca-nss-host-drv, 0, 0, 0644, $(MODULE_TARGET_PATH)/qca-nss-netlink.ko, $(MODULE_INSTALL_PATH)/kernel/drivers/qca-nss-netlink.ko, n)
ifneq ($(PTXCONF_QCA_NSS_HOST_DRV_FIRMWARE_URL),)
	cp $(PTXCONF_QCA_NSS_HOST_DRV_FIRMWARE_URL)/femto.bin $(IMAGEDIR)/.
endif
endif

	@$(call install_finish, qca-nss-host-drv)
	@$(call touch)

# ----------------------------------------------------------------------------
# Clean
# ----------------------------------------------------------------------------

qca-nss-host-drv_clean:
	$(call clean,$(BUILDDIR)/$(QCA_NSS_HOST_DRV))
	rm -rf $(STATEDIR)/qca-nss-host-drv.*
	rm -rf $(PKGDIR)/*qca-nss-host-drv*
	rm -rf $(QCA_NSS_HOST_DRV_DIR)
# vim: syntax=make
