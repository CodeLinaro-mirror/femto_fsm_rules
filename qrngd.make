PACKAGES-$(PTXCONF_QRNGD) += qrngd

# Paths and names
QRNGD_VERSION	:= 1.0.0
QRNGD		:= qrngd-$(QRNGD_VERSION)
QRNGD_SRCDIR	:= $(PTXDIST_WORKSPACE)/opensource/qrngd
QRNGD_URL	:= file://$(QRNGD_SRCDIR)
QRNGD_DIR	:= $(BUILDDIR)/$(QRNGD)

QRNGD_MK = $(QRNGD_DIR)/Makefile

# ----------------------------------------------------------------------------
# Get
# ----------------------------------------------------------------------------

$(STATEDIR)/qrngd.get:
	@$(call targetinfo, $@)
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Extract
# ----------------------------------------------------------------------------

$(STATEDIR)/qrngd.extract:
	@$(call targetinfo, $@)
	mkdir -p $(QRNGD_DIR)
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------

QRNGD_PATH     := PATH=$(CROSS_PATH)
QRNGD_ENV      := $(CROSS_ENV)
QRNGD_MAKEVARS += QRNGD_DIR=$(BUILDDIR)/$(QRNGD)
QRNGD_MAKEVARS += -C $(QRNGD_DIR)
# Location of source directory used by vpath
QRNGD_MAKEVARS += SRCDIR=$(QRNGD_SRCDIR)
QRNGD_MAKEVARS += $(PARALLELMFLAGS)

$(STATEDIR)/qrngd.prepare:
	@$(call targetinfo, $@)
	@echo 'vpath %.c $$(SRCDIR)' > $(QRNGD_MK)
	@echo 'CFLAGS += $$(patsubst -Werror,,$$(QCT_CFLAGS)) -DAID_SYSTEM=1000 -I.' >> $(QRNGD_MK)
	@echo -n 'all: qrngd ' >> $(QRNGD_MK)
ifeq ($(PTXCONF_QRNGD_TEST),y)
	@echo -n 'qrngtest ' >> $(QRNGD_MK)
endif
	@echo '' >> $(QRNGD_MK)
	@echo 'qrngd: qrngd.c' >> $(QRNGD_MK)
	@echo 'qrngtest: qrngtest.c' >> $(QRNGD_MK)
	@mkdir -p $(QRNGD_DIR)/private
	@echo "#include <stdarg.h>" > $(QRNGD_DIR)/private/android_filesystem_config.h
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------

$(STATEDIR)/qrngd.compile:
	@$(call targetinfo, $@)
	$(QRNGD_ENV) $(QRNGD_PATH) $(MAKE) $(QRNGD_MAKEVARS)
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Install
# ----------------------------------------------------------------------------

$(STATEDIR)/qrngd.install:
	@$(call targetinfo, $@)
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Target-Install
# ----------------------------------------------------------------------------

$(STATEDIR)/qrngd.targetinstall:
	@$(call targetinfo, $@)

	@$(call install_init, qrngd)
	@$(call install_fixup, qrngd,PACKAGE,qrngd)
	@$(call install_fixup, qrngd,PRIORITY,optional)
	@$(call install_fixup, qrngd,VERSION,$(QRNGD_VERSION))
	@$(call install_fixup, qrngd,SECTION,base)
	@$(call install_fixup, qrngd,AUTHOR,"QUALCOMM")
	@$(call install_fixup, qrngd,DEPENDS,)
	@$(call install_fixup, qrngd,DESCRIPTION,missing)
	@$(call install_copy, qrngd, 0, 0, 0755, $(QRNGD_DIR)/qrngd, $(PTXCONF_QCOM_BIN_INSTALL_PATH)/qrngd)
ifeq ($(PTXCONF_QRNGD_TEST),y)
	@$(call install_copy, qrngd, 0, 0, 0755, $(QRNGD_DIR)/qrngtest, $(PTXCONF_QCOM_TEST_INSTALL_PATH)/qrngtest)
endif
	@$(call install_finish, qrngd)
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Clean
# ----------------------------------------------------------------------------

qrngd_clean:
	rm -rf $(STATEDIR)/qrngd.*
	rm -rf $(QRNGD_DIR)
