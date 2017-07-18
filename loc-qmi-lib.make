PACKAGES-$(PTXCONF_LOC_QMI_LIB) += loc-qmi-lib

# Paths and names
LOC_QMI_LIB_VERSION := 1.0.0
LOC_QMI_LIB         := loc-qmi-lib-$(LOC_QMI_LIB_VERSION)
# path to directory containing source files
LOC_QMI_LIB_SRCDIR  := $(PTXDIST_WORKSPACE)/opensource/location/loc_api/loc_api_v02
LOC_QMI_LIB_URL     := file://$(LOC_QMI_LIB_SRCDIR)
LOC_QMI_LIB_DIR     := $(BUILDDIR)/$(LOC_QMI_LIB)

LIBLOCQMI_DIR = $(LOC_QMI_LIB_DIR)/liblocqmi
LIBLOCQMI_MK = $(LIBLOCQMI_DIR)/Makefile

LOC_QMI_LIBVER   := $(LOC_QMI_LIB_VERSION)
LOC_QMI_LIBMAJOR := $(basename $(basename $(LOC_QMI_LIBVER)))

# ----------------------------------------------------------------------------
# Get
# ----------------------------------------------------------------------------

$(STATEDIR)/loc-qmi-lib.get:
	@$(call targetinfo, $@)
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Extract
# ----------------------------------------------------------------------------

$(STATEDIR)/loc-qmi-lib.extract:
	@$(call targetinfo, $@)
	mkdir -p $(LOC_QMI_LIB_DIR)
ifeq ($(PTXCONF_LOC_QMI_LIB),y)
	mkdir -p $(LIBLOCQMI_DIR)
endif
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------

# Location of source directory used by vpath
LOC_QMI_LIB_MAKEVARS += $(PARALLELMFLAGS)
LOC_QMI_LIB_MAKEVARS += PTXCONF_SYSROOT_TARGET=$(PTXCONF_SYSROOT_TARGET)

$(STATEDIR)/loc-qmi-lib.prepare:
	@$(call targetinfo, $@)
ifeq ($(PTXCONF_LOC_QMI_LIB),y)
	# libloc_api_v02.so
	@echo 'CC = $(CROSS_CC)' > $(LIBLOCQMI_MK)
	@echo '' >> $(LIBLOCQMI_MK)
	@echo '$(info SRCDIR $(SRCDIR))' >> $(LIBLOCQMI_MK)
	@echo 'CFLAGS += -fPIC' >> $(LIBLOCQMI_MK)
	@echo 'CFLAGS += -DLOC_UTIL_TARGET_OFF_TARGET' >> $(LIBLOCQMI_MK)
	@echo 'CFLAGS += -D__LOC_API_V02_LOG_SILENT__' >> $(LIBLOCQMI_MK)
	@echo 'CFLAGS += $$(patsubst -Werror,,$$(QCT_CFLAGS))' >> $(LIBLOCQMI_MK)
	@echo 'CFLAGS += -I$$(SRCDIR)' >> $(LIBLOCQMI_MK)
	@echo 'CFLAGS += -I$$(PTXCONF_SYSROOT_TARGET)/include' >> $(LIBLOCQMI_MK)
	@echo '' >> $(LIBLOCQMI_MK)
	@echo 'vpath %.c $$(SRCDIR)' >> $(LIBLOCQMI_MK)
	@echo '' >> $(LIBLOCQMI_MK)
	@echo 'all: libloc_api_v02.so' >> $(LIBLOCQMI_MK)
	@echo '' >> $(LIBLOCQMI_MK)
	@echo 'libloc_api_v02.so: loc_api_v02_client.o location_service_v02.o' >> $(LIBLOCQMI_MK)
	@echo '	$$(CC) $$(QCT_CFLAGS) $$(QCT_LDFLAGS_SO) $$(LDFLAGS) -Wl,-soname,libloc_api_v02.so -o $$@ $$^' >> $(LIBLOCQMI_MK)
endif
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------

$(STATEDIR)/loc-qmi-lib.compile:
	@$(call targetinfo, $@)
ifeq ($(PTXCONF_LOC_QMI_LIB),y)
	$(LOC_QMI_LIB_PATH) $(MAKE) -C $(LIBLOCQMI_DIR) SRCDIR=$(LOC_QMI_LIB_SRCDIR) $(LOC_QMI_LIB_MAKEVARS)
endif
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Install
# ----------------------------------------------------------------------------

$(STATEDIR)/loc-qmi-lib.install:
	@$(call targetinfo, $@)

ifeq ($(PTXCONF_LOC_QMI_LIB),y)
	@cp -f $(LOC_QMI_LIB_SRCDIR)/*.h $(PTXCONF_SYSROOT_TARGET)/include
	@cp -f $(LIBLOCQMI_DIR)/libloc_api_v02.so $(PTXCONF_SYSROOT_TARGET)/lib/libloc_api_v02.so.$(LOC_QMI_LIBVER)
	@ln -sf $(PTXCONF_SYSROOT_TARGET)/lib/libloc_api_v02.so.$(LOC_QMI_LIBVER) $(PTXCONF_SYSROOT_TARGET)/lib/libloc_api_v02.so.$(LOC_QMI_LIBMAJOR)
	@ln -sf $(PTXCONF_SYSROOT_TARGET)/lib/libloc_api_v02.so.$(LOC_QMI_LIBMAJOR) $(PTXCONF_SYSROOT_TARGET)/lib/libloc_api_v02.so

endif
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Target-Install
# ----------------------------------------------------------------------------

$(STATEDIR)/loc-qmi-lib.targetinstall:
	@$(call targetinfo, $@)

	@$(call install_init, loc-qmi-lib)
	@$(call install_fixup, loc-qmi-lib,PACKAGE,loc-qmi-lib)
	@$(call install_fixup, loc-qmi-lib,PRIORITY,optional)
	@$(call install_fixup, loc-qmi-lib,VERSION,$(LOC_QMI_LIB_VERSION))
	@$(call install_fixup, loc-qmi-lib,SECTION,base)
	@$(call install_fixup, loc-qmi-lib,AUTHOR,"QCOM")
	@$(call install_fixup, loc-qmi-lib,DEPENDS,)
	@$(call install_fixup, loc-qmi-lib,DESCRIPTION,missing)

	@$(call install_copy, loc-qmi-lib, 0, 0, 0644, $(LIBLOCQMI_DIR)/libloc_api_v02.so, $(PTXCONF_QCOM_LIB_INSTALL_PATH)/libloc_api_v02.so.$(LOC_QMI_LIBVER))
	@$(call install_link, loc-qmi-lib, libloc_api_v02.so.$(LOC_QMI_LIBVER), $(PTXCONF_QCOM_LIB_INSTALL_PATH)/libloc_api_v02.so.$(LOC_QMI_LIBMAJOR))
	@$(call install_link, loc-qmi-lib, libloc_api_v02.so.$(LOC_QMI_LIBMAJOR), $(PTXCONF_QCOM_LIB_INSTALL_PATH)/libloc_api_v02.so)

	@$(call install_finish, loc-qmi-lib)

	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Clean
# ----------------------------------------------------------------------------

loc-qmi-lib_clean:
	rm -rf $(STATEDIR)/loc-qmi-lib.*
	rm -rf $(LOC_QMI_LIB_DIR)
