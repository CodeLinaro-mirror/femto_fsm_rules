# We provide this package
HOST_PACKAGES-$(PTXCONF_HOST_SYSTEM_CORE_FASTBOOT) += host-system-core-fastboot

# Paths and names
HOST_SYSTEM_CORE_FASTBOOT_VERSION := 1.0
HOST_SYSTEM_CORE_FASTBOOT := \
	system/core/fastboot-$(HOST_SYSTEM_CORE_FASTBOOT_VERSION)
# path to directory containing source files
HOST_SYSTEM_CORE_FASTBOOT_SRCDIR := \
	$(PTXDIST_WORKSPACE)/opensource/system/core/fastboot
HOST_SYSTEM_CORE_FASTBOOT_URL := file://$(HOST_SYSTEM_CORE_FASTBOOT_SRCDIR)
HOST_SYSTEM_CORE_FASTBOOT_DIR := $(HOST_BUILDDIR)/$(HOST_SYSTEM_CORE_FASTBOOT)

# ----------------------------------------------------------------------------
# Extract
# ----------------------------------------------------------------------------
$(STATEDIR)/host-system-core-fastboot.extract:
	@$(call targetinfo)
	mkdir -p $(HOST_SYSTEM_CORE_FASTBOOT_DIR)
	@$(call touch)

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------
FASTBOOT_SRC := protocol.c engine.c bootimg.c fastboot.c usb_linux.c util_linux.c
FASTBOOT_MK := $(HOST_SYSTEM_CORE_FASTBOOT_DIR)/Makefile
FASTBOOT_CFLAGS := \
	$(patsubst -Wno-unused-but-set-variable,,\
		$(patsubst -Werror,,$(QCT_CFLAGS))) \
	-I$(HOST_SYSTEM_CORE_FASTBOOT_SRCDIR)/../include \
	-I$(HOST_SYSTEM_CORE_FASTBOOT_SRCDIR)/../mkbootimg \
	-I$(HOST_SYSTEM_CORE_FASTBOOT_SRCDIR)/../../extras/ext4_utils
FASTBOOT_LDFLAGS = -L$(PTXCONF_SYSROOT_HOST)/lib
FASTBOOT_LDLIBS = \
	-lzipfile \
	-lext4_utils \
	-lsparse \
	-lz \
	-lselinux


$(STATEDIR)/host-system-core-fastboot.prepare:
	@$(call targetinfo)
	@echo 'CFLAGS += $(FASTBOOT_CFLAGS)' > $(FASTBOOT_MK)
	@echo 'LDFLAGS += $(FASTBOOT_LDFLAGS)' >> $(FASTBOOT_MK)
	@echo 'LDLIBS += $(FASTBOOT_LDLIBS)' >> $(FASTBOOT_MK)
	@echo '' >> $(FASTBOOT_MK)
	@echo 'vpath %.c $(HOST_SYSTEM_CORE_FASTBOOT_SRCDIR)' >> $(FASTBOOT_MK)
	@echo 'vpath %.c $(HOST_SYSTEM_CORE_FASTBOOT_SRCDIR)/../mkbootimg' >> $(FASTBOOT_MK)
	@echo '' >> $(FASTBOOT_MK)
	@echo 'all: fastboot' >> $(FASTBOOT_MK)
	@echo '' >> $(FASTBOOT_MK)
	@echo 'fastboot: $(FASTBOOT_SRC)' >> $(FASTBOOT_MK)
	@echo '	$$(CC) $$(CFLAGS) $$(LDFLAGS) -o $$@ $$^ $$(LDLIBS)' >> $(FASTBOOT_MK)
	@$(call touch)

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------
HOST_SYSTEM_CORE_FASTBOOT_PATH = PATH=$(HOST_PATH)
HOST_SYSTEM_CORE_FASTBOOT_MAKE_ENV = $(HOST_ENV)

# ----------------------------------------------------------------------------
# Install
# ----------------------------------------------------------------------------
$(STATEDIR)/host-system-core-fastboot.install:
	@$(call targetinfo)
	@install -v -d -m0755 $(HOST_SYSTEM_CORE_FASTBOOT_PKGDIR)/bin
	@install -v -m0755 $(HOST_SYSTEM_CORE_FASTBOOT_DIR)/fastboot \
		$(HOST_SYSTEM_CORE_FASTBOOT_PKGDIR)/bin/
	@$(call touch)

# vim: syntax=make
