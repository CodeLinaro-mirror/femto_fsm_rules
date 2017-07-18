PACKAGES-$(PTXCONF_LK) += lk
#
# Paths and names
#
LK_VERSION	:= 1.0.0
LK		:= lk-$(LK_VERSION)
LK_SRCDIR	:= $(PTXDIST_WORKSPACE)/opensource/lk
LK_URL	:= file://$(LK_SRCDIR)
LK_DIR	:= $(BUILDDIR)/$(LK)
LK_BUILD_DIR := $(PTXDIST_WORKSPACE)/platform-$(PTXCONF_PLATFORM)

ifeq "$(findstring fsm8064_ep, $(PTXCONF_PLATFORM))" "fsm8064_ep"
	LK_PLATFORM := msm8960
else ifeq "$(findstring fsm9900_cdp, $(PTXCONF_PLATFORM))" "fsm9900_cdp"
	LK_PLATFORM := fsm9900
else ifeq "$(findstring fsm9900_aurata, $(PTXCONF_PLATFORM))" "fsm9900_aurata"
	LK_PLATFORM := fsm9900
else ifeq "$(findstring fsm9010_cdp, $(PTXCONF_PLATFORM))" "fsm9010_cdp"
	LK_PLATFORM := fsm9010
else ifeq "$(findstring fsm8974_cdp, $(PTXCONF_PLATFORM))" "fsm8974_cdp"
	LK_PLATFORM := msm8974
else
	LK_PLATFORM := $(PTXCONF_PLATFORM)
endif

# ----------------------------------------------------------------------------
# Get
# ----------------------------------------------------------------------------

$(STATEDIR)/lk.get:
	@$(call targetinfo, $@)
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Extract
# ----------------------------------------------------------------------------

$(STATEDIR)/lk.extract:
	@$(call targetinfo, $@)
	@$(call clean, $(LK_DIR))
ifneq ($(wildcard $(LK_SRCDIR)),)
	mkdir -p $(LK_DIR)
endif
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------

LK_PATH	:= PATH=$(CROSS_PATH)
LK_ENV 	:= $(CROSS_ENV)
LK_MAKEVARS += -C $(LK_SRCDIR)
LK_MAKEVARS += -f $(LK_SRCDIR)/makefile
LK_MAKEVARS += OBJDIR=$(LK_DIR)
LK_MAKEVARS += SRCDIR=$(LK_SRCDIR)
LK_MAKEVARS += -I$(LK_SRCDIR)
LK_MAKEVARS += PROJECT=$(LK_PLATFORM)
LK_MAKEVARS += ARCH=$(PTXCONF_ARCH_STRING)
LK_MAKEVARS += TOOLCHAIN_PREFIX=$(PTXCONF_COMPILER_PREFIX_BOOTLOADER)
LK_MAKEVARS += ENABLE_THUMB=false
LK_MAKEVARS += BOOTLOADER_OUT=$(LK_DIR)
LK_MAKEVARS += EMMC_BOOT=1
#LK_MAKEVARS += NOECHO= # make verbose build

#
# autoconf
#
LK_AUTOCONF := $(CROSS_AUTOCONF_USR)

$(STATEDIR)/lk.prepare:
	@$(call targetinfo, $@)
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------

$(STATEDIR)/lk.compile:
	@$(call targetinfo, $@)
ifneq ($(wildcard $(LK_SRCDIR)),)
	$(LK_ENV) $(LK_PATH) $(MAKE) $(LK_MAKEVARS) $(PARALLELMFLAGS)
endif
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Install
# ----------------------------------------------------------------------------

$(STATEDIR)/lk.install:
	@$(call targetinfo, $@)
ifneq ($(wildcard $(LK_SRCDIR)),)
	cp -f $(LK_BUILD_DIR)/emmc_appsboot.mbn $(LK_BUILD_DIR)/images/emmc_appsboot.mbn
endif
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Target-Install
# ----------------------------------------------------------------------------

$(STATEDIR)/lk.targetinstall:
	@$(call targetinfo, $@)

	@$(call install_init, lk)
	@$(call install_fixup, lk,PACKAGE,lk)
	@$(call install_fixup, lk,PRIORITY,optional)
	@$(call install_fixup, lk,VERSION,$(LK_VERSION))
	@$(call install_fixup, lk,SECTION,base)
	@$(call install_fixup, lk,AUTHOR,"Qualcomm")
	@$(call install_fixup, lk,DEPENDS,)
	@$(call install_fixup, lk,DESCRIPTION,missing)

	@$(call install_finish, lk)
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Clean
# ----------------------------------------------------------------------------

lk_clean:
	rm -rf $(STATEDIR)/lk.*
	rm -rf $(PKGDIR)/lk_*
	rm -rf $(LK_DIR)

# vim: syntax=make
