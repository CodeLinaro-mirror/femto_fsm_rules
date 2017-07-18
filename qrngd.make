PACKAGES-$(PTXCONF_QRNGD) += qrngd

# Paths and names
QRNGD_VERSION := 1.0.0
QRNGD         := qrngd-$(QRNGD_VERSION)
QRNGD_SRCDIR  := $(PTXDIST_WORKSPACE)/opensource/qrngd
QRNGD_URL     := file://$(QRNGD_SRCDIR)
QRNGD_DIR     := $(BUILDDIR)/$(QRNGD)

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
QRNGD_MK := $(QRNGD_DIR)/Makefile

$(STATEDIR)/qrngd.prepare:
	@$(call targetinfo)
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
	@$(call touch)

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------
QRNGD_PATH = PATH=$(CROSS_PATH)

QRNGD_EXTRA_ENV = \
	QRNGD_DIR=$(QRNGD_DIR) \
	SRCDIR=$(QRNGD_SRCDIR)

QRNGD_MAKE_ENV = $(CROSS_ENV) $(QRNGD_EXTRA_ENV)

# ----------------------------------------------------------------------------
# Install
# ----------------------------------------------------------------------------
$(STATEDIR)/qrngd.install:
	@$(call targetinfo)
	@install -v -m0755 -d $(QRNGD_PKGDIR)/$(PTXCONF_QCOM_BIN_INSTALL_PATH)
	@install -v -m0755 $(QRNGD_DIR)/qrngd \
		$(QRNGD_PKGDIR)/$(PTXCONF_QCOM_BIN_INSTALL_PATH)/
ifeq ($(PTXCONF_QRNGD_TEST),y)
	@install -v -m0755 -d $(QRNGD_PKGDIR)/$(PTXCONF_QCOM_TEST_INSTALL_PATH)
	@install -v -m0755 $(QRNGD_DIR)/qrngtest \
		$(QRNGD_PKGDIR)/$(PTXCONF_QCOM_TEST_INSTALL_PATH)
endif
	@$(call touch)

# ----------------------------------------------------------------------------
# Target-Install
# ----------------------------------------------------------------------------
QRNGD_PATHS = $(PTXCONF_QCOM_BIN_INSTALL_PATH)
ifeq ($(PTXCONF_QRNGD_TEST),y)
QRNGD_PATHS += $(PTXCONF_QCOM_TEST_INSTALL_PATH)
endif

$(STATEDIR)/qrngd.targetinstall:
	@$(call targetinfo)
	@$(call install_init, qrngd)
	@$(call install_fixup, qrngd,PACKAGE,qrngd)
	@$(call install_fixup, qrngd,PRIORITY,optional)
	@$(call install_fixup, qrngd,VERSION,$(QRNGD_VERSION))
	@$(call install_fixup, qrngd,SECTION,base)
	@$(call install_fixup, qrngd,AUTHOR,missing)
	@$(call install_fixup, qrngd,DEPENDS,)
	@$(call install_fixup, qrngd,DESCRIPTION,missing)
	@$(foreach path, $(QRNGD_PATHS), \
		$(call install_tree, qrngd, 0, 0, -, $(path)))
	@$(call install_finish, qrngd)
	@$(call touch)

# vim: syntax=make
