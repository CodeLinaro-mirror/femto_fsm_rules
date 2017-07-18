PACKAGES-$(PTXCONF_LOC_QMI_LIB) += loc-qmi-lib

# Paths and names
LOC_QMI_LIB_VERSION := 1.0.0
LOC_QMI_LIB         := loc-qmi-lib-$(LOC_QMI_LIB_VERSION)
# path to directory containing source files
LOC_QMI_LIB_SRCDIR  := \
	$(PTXDIST_WORKSPACE)/opensource/location/loc_api/loc_api_v02
LOC_QMI_LIB_URL     := file://$(LOC_QMI_LIB_SRCDIR)
LOC_QMI_LIB_DIR     := $(BUILDDIR)/$(LOC_QMI_LIB)

LIBLOCQMI_DIR = $(LOC_QMI_LIB_DIR)/liblocqmi
LIBLOCQMI_MK = $(LIBLOCQMI_DIR)/Makefile

LOC_QMI_LIB_LIBVER   := $(LOC_QMI_LIB_VERSION)
LOC_QMI_LIB_LIBMAJOR := $(basename $(basename $(LOC_QMI_LIB_LIBVER)))

# ----------------------------------------------------------------------------
# Extract
# ----------------------------------------------------------------------------

$(STATEDIR)/loc-qmi-lib.extract:
	@$(call targetinfo)
	mkdir -p $(LOC_QMI_LIB_DIR)
	mkdir -p $(LIBLOCQMI_DIR)
	@$(call touch)

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------
$(STATEDIR)/loc-qmi-lib.prepare:
	@$(call targetinfo)
	@echo 'CC = $(CROSS_CC)' > $(LIBLOCQMI_MK)
	@echo '' >> $(LIBLOCQMI_MK)
	@echo '$(info SRCDIR $(SRCDIR))' >> $(LIBLOCQMI_MK)
	@echo 'CFLAGS += -fPIC' >> $(LIBLOCQMI_MK)
	@echo 'CFLAGS += -DLOC_UTIL_TARGET_OFF_TARGET' >> $(LIBLOCQMI_MK)
	@echo 'CFLAGS += -D__LOC_API_V02_LOG_SILENT__' >> $(LIBLOCQMI_MK)
	@echo 'CFLAGS += $$(patsubst -Werror,,$$(QCT_CFLAGS))' >> $(LIBLOCQMI_MK)
	@echo 'CFLAGS += -I$$(SRCDIR)' >> $(LIBLOCQMI_MK)
	@echo '' >> $(LIBLOCQMI_MK)
	@echo 'vpath %.c $$(SRCDIR)' >> $(LIBLOCQMI_MK)
	@echo '' >> $(LIBLOCQMI_MK)
	@echo 'all: libloc_api_v02.so' >> $(LIBLOCQMI_MK)
	@echo '' >> $(LIBLOCQMI_MK)
	@echo 'libloc_api_v02.so: loc_api_v02_client.o location_service_v02.o' >> $(LIBLOCQMI_MK)
	@echo '	$$(CC) $$(QCT_CFLAGS) $$(QCT_LDFLAGS_SO) $$(LDFLAGS) -Wl,-soname,libloc_api_v02.so -o $$@ $$^' >> $(LIBLOCQMI_MK)
	@$(call touch)

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------
LOC_QMI_LIB_PATH = PATH=$(CROSS_PATH)
LOC_QMI_LIB_EXTRA_ENV := SRCDIR=$(LOC_QMI_LIB_SRCDIR)
LOC_QMI_LIB_MAKE_OPT := -C $(LIBLOCQMI_DIR)
LOC_QMI_LIB_MAKE_ENV = $(CROSS_ENV) $(LOC_QMI_LIB_EXTRA_ENV)

# ----------------------------------------------------------------------------
# Install
# ----------------------------------------------------------------------------
LIBNAME := libloc_api_v02.so

$(STATEDIR)/loc-qmi-lib.install:
	@$(call targetinfo)
	@install -v -m0755 -d $(LOC_QMI_LIB_PKGDIR)/include \
		$(LOC_QMI_LIB_PKGDIR)/$(PTXCONF_QCOM_LIB_INSTALL_PATH)
	@install -v -m0644 $(LOC_QMI_LIB_SRCDIR)/*.h $(LOC_QMI_LIB_PKGDIR)/include/
	@install -v -m0644 $(LIBLOCQMI_DIR)/$(LIBNAME) \
		$(LOC_QMI_LIB_PKGDIR)/$(PTXCONF_QCOM_LIB_INSTALL_PATH)/$(LIBNAME).$(LOC_QMI_LIB_LIBVER)
	@ln -sf $(LIBNAME).$(LOC_QMI_LIB_LIBVER) \
			$(LOC_QMI_LIB_PKGDIR)/$(PTXCONF_QCOM_LIB_INSTALL_PATH)/$(LIBNAME).$(LOC_QMI_LIB_LIBMAJOR)
	@ln -sf $(LIBNAME).$(LOC_QMI_LIB_LIBVER) \
		$(LOC_QMI_LIB_PKGDIR)/$(PTXCONF_QCOM_LIB_INSTALL_PATH)/$(LIBNAME)
	@$(call touch)

# ----------------------------------------------------------------------------
# Target-Install
# ----------------------------------------------------------------------------
$(STATEDIR)/loc-qmi-lib.targetinstall:
	@$(call targetinfo)
	@$(call install_init, loc-qmi-lib)
	@$(call install_fixup, loc-qmi-lib,PACKAGE,loc-qmi-lib)
	@$(call install_fixup, loc-qmi-lib,PRIORITY,optional)
	@$(call install_fixup, loc-qmi-lib,VERSION,$(LOC_QMI_LIB_VERSION))
	@$(call install_fixup, loc-qmi-lib,SECTION,base)
	@$(call install_fixup, loc-qmi-lib,AUTHOR,missing)
	@$(call install_fixup, loc-qmi-lib,DEPENDS,)
	@$(call install_fixup, loc-qmi-lib,DESCRIPTION,missing)
	@$(call install_lib, loc-qmi-lib, 0, 0, 0644, libloc_api_v02, \
		$(PTXCONF_QTI_BASE_PATH))
	@$(call install_finish, loc-qmi-lib)
	@$(call touch)

# vim: syntax=make
