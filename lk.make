PACKAGES-$(PTXCONF_LK) += lk
QTI_PACKAGES-$(PTXCONF_LK) += lk

LK_VERSION := 1.0.0
LK_SRCDIR  := $(PTXDIST_WORKSPACE)/opensource/lk

ifeq "$(findstring fsm9900_cdp, $(PTXCONF_PLATFORM))" "fsm9900_cdp"
	LK_PLATFORM := fsm9900
else ifeq "$(findstring fsm9010_cdp, $(PTXCONF_PLATFORM))" "fsm9010_cdp"
	LK_PLATFORM := fsm9010
else
	LK_PLATFORM := $(PTXCONF_PLATFORM)
endif

LK_IMAGES = $(LK_DIR)/emmc_appsboot.mbn

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------

# This ordering is intentional to ensure the build compiles properly
LK_MAKE_OPT = -C $(LK_SRCDIR) -f $(LK_SRCDIR)/makefile \
	$(LK_PLATFORM) \
	ARCH=$(PTXCONF_ARCH_STRING) \
	TOOLCHAIN_PREFIX=$(PTXCONF_COMPILER_PREFIX_BOOTLOADER) \
	ENABLE_THUMB=false \
	BOOTLOADER_OUT=$(LK_DIR) \
	EMMC_BOOT=1

# ----------------------------------------------------------------------------
# Install
# ----------------------------------------------------------------------------
$(STATEDIR)/lk.install:
	@$(call targetinfo)
	@$(call touch)

# ----------------------------------------------------------------------------
# Target-Install
# ----------------------------------------------------------------------------
LK_AUTHOR := missing

# vim: syntax=make
