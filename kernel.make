#
# -*-makefile-*-
#
# Copyright (C) 2002-2009 by Pengutronix e.K., Hildesheim, Germany
#               2010 by Marc Kleine-Budde <mkl@pengutronix.de>
#
# See CREDITS for details about who has contributed to this project.
#
# For further information about the PTXdist project and license conditions
# see the README file.
#

#
# We provide this package
#
PACKAGES-$(PTXCONF_KERNEL) += kernel

#
# Paths and names
#
KERNEL             := linux-$(KERNEL_VERSION)

KERNEL_SRCDIR      := $(call remove_quotes, $(PTXCONF_KERNEL_SRC_PATH))
KERNEL_URL         := file://$(KERNEL_SRCDIR)

KERNEL_CONFIG_FILE := $(call remove_quotes, $(PTXCONF_KERNEL_CONFIG))
KERNEL_CONFIG      := $(KERNEL_SRCDIR)/$(KERNEL_CONFIG_FILE)

KERNEL_DIR         := $(BUILDDIR)/kernel
KERNEL_OBJDIR      := $(KERNEL_DIR)

# ----------------------------------------------------------------------------
# Extract
# ----------------------------------------------------------------------------

# Nothing to extract. Just create the build/object directory
$(STATEDIR)/kernel.extract:
	@$(call targetinfo)
	@mkdir -p $(KERNEL_DIR)
	@$(call touch)

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------

KERNEL_PATH = PATH=$(CROSS_PATH)
KERNEL_MAKE_ENV := KCONFIG_NOTIMESTAMP=true

KERNEL_MAKE_OPT = \
	$(PARALLELMFLAGS) \
	V=$(PTXDIST_VERBOSE) \
	ARCH=$(PTXCONF_KERNEL_ARCH_STRING) \
	CROSS_COMPILE=$(KERNEL_CROSS_COMPILE) \
	INSTALL_MOD_PATH=$(KERNEL_PKGDIR) \
	PTX_KERNEL_DIR=$(KERNEL_SRCDIR) \
	O=$(KERNEL_DIR) \
	$(call remove_quotes,$(PTXCONF_KERNEL_EXTRA_MAKEVARS))

ifdef PTXCONF_KERNEL_MODULES_INSTALL
KERNEL_MAKE_OPT += \
	DEPMOD=$(PTXCONF_SYSROOT_HOST)/sbin/depmod
endif

#
# support the different kernel image formats
#
KERNEL_IMAGE := $(call remove_quotes, $(PTXCONF_KERNEL_IMAGE))-dtb

# these are sane default
KERNEL_IMAGE_PATH_y := \
	$(KERNEL_DIR)/arch/$(PTXCONF_KERNEL_ARCH_STRING)/boot/$(KERNEL_IMAGE)

# vmlinux is special
KERNEL_IMAGE_PATH_$(PTXCONF_KERNEL_IMAGE_VMLINUX) := $(KERNEL_DIR)/vmlinux

ifdef PTXCONF_KERNEL
$(KERNEL_CONFIG):
	@echo
	@echo "*************************************************************************"
	@echo "**** Please generate a kernelconfig with 'ptxdist menuconfig kernel' ****"
	@echo "*************************************************************************"
	@echo
	@echo
	@exit 1
endif

ifdef PTXCONF_IMAGE_KERNEL_INITRAMFS
  $(error Initramfs support not available in kernel.make)
endif

$(STATEDIR)/kernel.prepare: $(KERNEL_CONFIG)
	@$(call targetinfo)
	@echo "Using kernel config file: $(KERNEL_CONFIG)"
	@+cd $(KERNEL_SRCDIR) && $(KERNEL_PATH) $(KERNEL_MAKE_ENV) $(MAKE) \
		$(KERNEL_MAKE_OPT) $(notdir $(KERNEL_CONFIG))
	@$(call ptx/oldconfig, KERNEL)
	@$(call touch)

# ----------------------------------------------------------------------------
# tags
# ----------------------------------------------------------------------------

$(STATEDIR)/kernel.tags:
	@$(call targetinfo)
	@+cd $(KERNEL_SRCDIR) && $(KERNEL_PATH) $(KERNEL_MAKE_ENV) $(MAKE) \
		$(KERNEL_MAKE_OPT) tags TAGS cscope
	@$(call touch)

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------

KERNEL_TOOL_PERF_OPTS := \
	NO_LIBPERL=1 \
	NO_LIBPYTHON=1 \
	NO_NEWT=1 \
	SLANG=1 \
	NO_GTK2=1 \
	DEMANGLE=1 \
	LIBEL=1 \
	NO_LIBUNWIND=1 \
	BACKTRACE=1 \
	NO_LIBNUMA=1 \
	NO_LIBAUDIT=1 \
	NO_LIBBIONIC=1 \
	NO_LIBCRYPTO=1 \
	LIBDW_DWARF_UNWIND=1 \
	NO_PERF_READ_VDSO32=1 \
	NO_PERF_READ_VDSOX32=1 \
	NO_ZLIB=1 \
	NO_LIBBABELTRACE=1 \
	NO_LZMA=1 \
	NO_LIBBPF=1 \
	EXTRA_CFLAGS="-D_DEFAULT_SOURCE -Wno-maybe-uninitialized"

ifdef PTXCONF_KERNEL_DTBS_LIST
  KERNEL_DTBS := dtbs
endif

ifeq "$(PTXCONF_KERNEL_ARCH_STRING)" "arm64"
  KERNEL_TOOL_PERF_OPTS += NO_AUXTRACE=1
else
  KERNEL_TOOL_PERF_OPTS += AUXTRACE=1
endif

$(STATEDIR)/kernel.compile:
	@$(call targetinfo)

	@+cd $(KERNEL_SRCDIR) && $(KERNEL_PATH) $(KERNEL_MAKE_ENV) $(MAKE) \
		$(KERNEL_MAKE_OPT) $(KERNEL_DTBS)

	@+cd $(KERNEL_SRCDIR) && $(KERNEL_PATH) $(KERNEL_MAKE_ENV) $(MAKE) \
		$(KERNEL_MAKE_OPT) $(KERNEL_IMAGE) $(PTXCONF_KERNEL_MODULES_BUILD)

ifdef PTXCONF_KERNEL_TOOL_PERF
	@+cd $(KERNEL_SRCDIR) && $(KERNEL_PATH) $(KERNEL_MAKE_ENV) $(MAKE) \
		$(KERNEL_MAKE_OPT) $(KERNEL_TOOL_PERF_OPTS) tools/perf
endif

	@$(call touch)

# ----------------------------------------------------------------------------
# Install
# ----------------------------------------------------------------------------

$(STATEDIR)/kernel.install:
	@$(call targetinfo)
	@rm -rf $(KERNEL_PKGDIR) && install -v -m0755 -d $(KERNEL_PKGDIR)/bin/dtc
ifdef PTXCONF_KERNEL_MODULES_INSTALL
	@cd $(KERNEL_SRCDIR) && $(KERNEL_PATH) $(KERNEL_MAKE_ENV) $(MAKE) \
		$(KERNEL_MAKE_OPT) modules_install
endif
ifdef PTXCONF_KERNEL_DTC
	@install -v -m0755 $(KERNEL_SRCDIR)/scripts/dtc/dtc $(KERNEL_PKGDIR)/bin/dtc/
endif
	@$(call touch)


# ----------------------------------------------------------------------------
# Target-Install
# ----------------------------------------------------------------------------

$(STATEDIR)/kernel.targetinstall:
	@$(call targetinfo)

# delete the kernel image, it might be out-of-date
	@rm -f $(IMAGEDIR)/linuximage

ifdef PTXCONF_KERNEL_XPKG
	@$(call install_init,  kernel)
	@$(call install_fixup, kernel, PRIORITY,optional)
	@$(call install_fixup, kernel, SECTION,base)
	@$(call install_fixup, kernel, AUTHOR,"Robert Schwebel <r.schwebel@pengutronix.de>")
	@$(call install_fixup, kernel, DESCRIPTION,missing)

	@$(call install_copy, kernel, 0, 0, 0755, /boot);

ifdef PTXCONF_KERNEL_INSTALL
	@$(call install_copy, kernel, 0, 0, 0644, $(KERNEL_IMAGE_PATH_y), \
		/boot/$(KERNEL_IMAGE), n)
endif

# install the ELF kernel image for debugging purpose
ifdef PTXCONF_KERNEL_VMLINUX
	@$(call install_copy, kernel, 0, 0, 0644, $(KERNEL_DIR)/vmlinux, \
		/boot/vmlinux, n)
endif

ifdef PTXCONF_KERNEL_TOOL_PERF
	@$(call install_copy, kernel, 0, 0, 0755, $(KERNEL_DIR)/tools/perf/perf, \
		/usr/bin/perf)
endif

	@$(call install_finish, kernel)
endif

	@$(call touch)


# ----------------------------------------------------------------------------
# Target-Install-post
# ----------------------------------------------------------------------------

ifdef PTXCONF_IMAGE_KERNEL_INSTALL_EARLY
$(STATEDIR)/kernel.targetinstall.post: $(IMAGEDIR)/linuximage
ifdef PTXCONF_IMAGE_KERNEL_LZOP
$(STATEDIR)/kernel.targetinstall.post: $(IMAGEDIR)/linuximage.lzo
endif
endif

$(STATEDIR)/kernel.targetinstall.post:
	@$(call targetinfo)
ifdef PTXCONF_KERNEL_MODULES_INSTALL
	@$(call install_init,  kernel-modules)
	@$(call install_fixup, kernel-modules, PRIORITY,optional)
	@$(call install_fixup, kernel-modules, SECTION,base)
	@$(call install_fixup, kernel-modules, AUTHOR,"Robert Schwebel <r.schwebel@pengutronix.de>")
	@$(call install_fixup, kernel-modules, DESCRIPTION,missing)
	@$(call install_glob, kernel-modules, 0, 0, -, /lib/modules, *.ko,, k)
	@$(call install_glob, kernel-modules, 0, 0, -, /lib/modules,, *.ko */build */source, n)
	@$(call install_finish, kernel-modules)
endif
	@$(call touch)


# ----------------------------------------------------------------------------
# oldconfig / menuconfig
# ----------------------------------------------------------------------------

kernel_oldconfig kernel_menuconfig kernel_nconfig: $(STATEDIR)/kernel.extract
ifdef PTXCONF_KERNEL_SAVEDEFCONFIG
	@+cd $(KERNEL_SRCDIR) && $(KERNEL_PATH) $(KERNEL_MAKE_ENV) $(MAKE) \
		$(KERNEL_MAKE_OPT) $(notdir $(KERNEL_CONFIG))
	@+cd $(KERNEL_SRCDIR) && $(KERNEL_PATH) $(KERNEL_MAKE_ENV) $(MAKE) \
		$(KERNEL_MAKE_OPT) $(subst kernel_,,$@)
	@+cd $(KERNEL_SRCDIR) &&  $(KERNEL_PATH) $(KERNEL_MAKE_ENV) $(MAKE) \
		$(KERNEL_MAKE_OPT) savedefconfig
	@if cmp -s $(KERNEL_DIR)/defconfig $(KERNEL_CONFIG); then \
		echo "kernel configuration unchanged"; \
	else \
		cp -v $(KERNEL_DIR)/defconfig $(KERNEL_CONFIG); \
	fi
else
	@if [ -e $(KERNEL_CONFIG) ]; then \
		cp $(KERNEL_CONFIG) $(KERNEL_DIR)/.config; \
	fi
	@+cd $(KERNEL_SRCDIR) && \
		$(KERNEL_PATH) $(KERNEL_MAKE_ENV) $(MAKE) $(KERNEL_MAKE_OPT) \
		$(subst kernel_,,$@)
	@if cmp -s $(KERNEL_DIR)/.config $(KERNEL_CONFIG); then \
		echo "kernel configuration unchanged"; \
	else \
		cp -v $(KERNEL_DIR)/.config $(KERNEL_CONFIG); \
	fi
endif

# vim: syntax=make
