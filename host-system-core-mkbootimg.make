# We provide this package
HOST_PACKAGES-$(PTXCONF_HOST_SYSTEM_CORE_MKBOOTIMG) += host-system-core-mkbootimg

# Paths and names
HOST_SYSTEM_CORE_MKBOOTIMG_VERSION := 1.0
HOST_SYSTEM_CORE_MKBOOTIMG := \
	system/core/mkbootimg-$(HOST_SYSTEM_CORE_MKBOOTIMG_VERSION)
HOST_SYSTEM_CORE_MKBOOTIMG_SRCDIR := \
	$(PTXDIST_WORKSPACE)/opensource/system/core/mkbootimg
HOST_SYSTEM_CORE_MKBOOTIMG_URL := file://$(HOST_SYSTEM_CORE_MKBOOTIMG_SRCDIR)
HOST_SYSTEM_CORE_MKBOOTIMG_DIR := $(HOST_BUILDDIR)/$(HOST_SYSTEM_CORE_MKBOOTIMG)

# ----------------------------------------------------------------------------
# Extract
# ----------------------------------------------------------------------------
$(STATEDIR)/host-system-core-mkbootimg.extract:
	@$(call targetinfo)
	mkdir -p $(HOST_SYSTEM_CORE_MKBOOTIMG_DIR)
	@$(call touch)

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------
ifneq "$(PTXCONF_PLATFORM_FSM8998)" "y"
MKBOOTIMG_SRC := mkbootimg.c
MKBOOTIMG_MK := $(HOST_SYSTEM_CORE_MKBOOTIMG_DIR)/Makefile
MKBOOTIMG_CFLAGS := \
	$(patsubst -Wno-unused-but-set-variable,,\
		$(patsubst -Werror,,$(QCT_CFLAGS))) \
	-I$(HOST_SYSTEM_CORE_MKBOOTIMG_SRCDIR)/../include
MKBOOTIMG_LDFLAGS := -L$(PTXCONF_SYSROOT_HOST)/lib
MKBOOTIMG_LDLIBS := -lmincrypt

$(STATEDIR)/host-system-core-mkbootimg.prepare:
	@$(call targetinfo)
	@echo 'CFLAGS += $(MKBOOTIMG_CFLAGS)' > $(MKBOOTIMG_MK)
	@echo 'LDFLAGS = $(MKBOOTIMG_LDFLAGS)' >> $(MKBOOTIMG_MK)
	@echo 'LDLIBS = $(MKBOOTIMG_LDLIBS)' >> $(MKBOOTIMG_MK)
	@echo '' >> $(MKBOOTIMG_MK)
	@echo 'vpath %.c $(HOST_SYSTEM_CORE_MKBOOTIMG_SRCDIR)' >> $(MKBOOTIMG_MK)
	@echo '' >> $(MKBOOTIMG_MK)
	@echo 'all: mkbootimg' >> $(MKBOOTIMG_MK)
	@echo '' >> $(MKBOOTIMG_MK)
	@echo 'mkbootimg: $(MKBOOTIMG_SRC)' >> $(MKBOOTIMG_MK)
	@echo '	$$(CC) $$(CFLAGS) $$(LDFLAGS) -o $$@ $$^ $$(LDLIBS)' >> $(MKBOOTIMG_MK)
	@$(call touch)
else
HOST_SYSTEM_CORE_MKBOOTIMG_CONF_TOOL := NO
endif

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------
HOST_SYSTEM_CORE_MKBOOTIMG_PATH = PATH=$(HOST_PATH)
HOST_SYSTEM_CORE_MKBOOTIMG_MAKE_ENV = $(HOST_ENV)

# Nothing to compile for this target
ifeq "$(PTXCONF_PLATFORM_FSM8998)" "y"
$(STATEDIR)/host-system-core-mkbootimg.compile:
	@$(call targetinfo)
	@$(call touch)
endif

# ----------------------------------------------------------------------------
# Install
# ----------------------------------------------------------------------------
ifeq "$(PTXCONF_PLATFORM_FSM8998)" "y"
MKBOOTIMG_DIR := $(HOST_SYSTEM_CORE_MKBOOTIMG_SRCDIR)
else
MKBOOTIMG_DIR := $(HOST_SYSTEM_CORE_MKBOOTIMG_DIR)
endif

$(STATEDIR)/host-system-core-mkbootimg.install:
	@$(call targetinfo)
	@install -v -m0755 -d $(HOST_SYSTEM_CORE_MKBOOTIMG_PKGDIR)/bin
	@install -v -m0755 $(MKBOOTIMG_DIR)/mkbootimg \
		$(HOST_SYSTEM_CORE_MKBOOTIMG_PKGDIR)/bin/
	@$(call touch)

# vim: syntax=make
