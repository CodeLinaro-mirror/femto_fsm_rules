# We provide this package
HOST_PACKAGES-$(PTXCONF_HOST_DEVICE_COMMON_DTBTOOL) += host-device-common-dtbtool

# Paths and names
HOST_DEVICE_COMMON_DTBTOOL_VERSION := 1.0
HOST_DEVICE_COMMON_DTBTOOL := \
	device/common/dtbtool-$(HOST_DEVICE_COMMON_DTBTOOL_VERSION)
# path to directory containing source files
HOST_DEVICE_COMMON_DTBTOOL_SRCDIR := \
	$(PTXDIST_WORKSPACE)/opensource/device/common/dtbtool
HOST_DEVICE_COMMON_DTBTOOL_URL := file://$(HOST_DEVICE_COMMON_DTBTOOL_SRCDIR)
HOST_DEVICE_COMMON_DTBTOOL_DIR := $(HOST_BUILDDIR)/$(HOST_DEVICE_COMMON_DTBTOOL)

# ----------------------------------------------------------------------------
# Extract
# ----------------------------------------------------------------------------
$(STATEDIR)/host-device-common-dtbtool.extract:
	@$(call targetinfo)
	mkdir -p $(HOST_DEVICE_COMMON_DTBTOOL_DIR)
	@$(call touch)

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------
DTBTOOL_SRC := dtbtool.c
DTBTOOL_MK := $(HOST_DEVICE_COMMON_DTBTOOL_DIR)/Makefile
DTBTOOL_CFLAGS := \
	$(patsubst -Wno-unused-but-set-variable,,\
		$(patsubst -Werror,,$(QCT_CFLAGS)))

$(STATEDIR)/host-device-common-dtbtool.prepare:
	@$(call targetinfo)
	# dtbtool
	@echo 'CFLAGS += $(DTBTOOL_CFLAGS)' > $(DTBTOOL_MK)
	@echo '' >> $(DTBTOOL_MK)
	@echo 'vpath %.c $(HOST_DEVICE_COMMON_DTBTOOL_SRCDIR)' >> $(DTBTOOL_MK)
	@echo '' >> $(DTBTOOL_MK)
	@echo 'all: dtbtool' >> $(DTBTOOL_MK)
	@echo '' >> $(DTBTOOL_MK)
	@echo 'dtbtool: $(DTBTOOL_SRC)' >> $(DTBTOOL_MK)
	@echo '	$$(CC) $$(CFLAGS) $$(LDFLAGS) -o $$@ $$^ $$(LDLIBS)' >> $(DTBTOOL_MK)
	@$(call touch)

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------
HOST_DEVICE_COMMON_DTBTOOL_PATH = PATH=$(HOST_PATH)
HOST_DEVICE_COMMON_DTBTOOL_MAKE_ENV = $(HOST_ENV)

# ----------------------------------------------------------------------------
# Install
# ----------------------------------------------------------------------------
$(STATEDIR)/host-device-common-dtbtool.install:
	@$(call targetinfo)
	@install -v -d -m0755 $(HOST_DEVICE_COMMON_DTBTOOL_PKGDIR)/bin
	@install -v -m0755 $(HOST_DEVICE_COMMON_DTBTOOL_DIR)/dtbtool \
		$(HOST_DEVICE_COMMON_DTBTOOL_PKGDIR)/bin/
	@$(call touch)

# vim: syntax=make
