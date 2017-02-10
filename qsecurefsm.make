#
# We provide this package
#
PACKAGES-$(PTXCONF_QSECUREFSM) += qsecurefsm

#
# Paths and names
#
QSECUREFSM_VERSION  := 1.0.0
QSECUREFSM		:= qsecurefsm-$(QSECUREFSM_VERSION)
QSECUREFSM_SRCDIR	:= $(PTXDIST_WORKSPACE)/../opensource/qsecurefsm
QSECUREFSM_IKE_SRCDIR	:= $(QSECUREFSM_SRCDIR)/qsecure-ike
QSECUREFSM_API_SRCDIR	:= $(QSECUREFSM_SRCDIR)/qsecure-api
QSECUREFSM_URL		:= file://$(QSECUREFSM_SRCDIR)
QSECUREFSM_DIR		:= $(BUILDDIR)/$(QSECUREFSM)
QSECUREFSM_LIBVER	:= $(QSECUREFSM_VERSION)
QSECUREFSM_LIBMAJOR	:= $(basename $(basename $(QSECUREFSM_LIBVER)))
QSECUREFSM_MAKESDIR    := $(QSECUREFSM_SRCDIR)/../../target/common/rules/common-makes

# ----------------------------------------------------------------------------
# Get
# ----------------------------------------------------------------------------
$(STATEDIR)/qsecurefsm.get:
	@$(call targetinfo)
	@$(call touch)

# ----------------------------------------------------------------------------
# Extract
# ----------------------------------------------------------------------------

$(STATEDIR)/qsecurefsm.extract:
	@$(call targetinfo)
# create a platform specific package directory for intermediate files.
# the default behavior is to create a symlink to the source directory.
ifneq ($(wildcard $(QSECUREFSM_SRCDIR)),)
	mkdir -p $(QSECUREFSM_DIR)
endif
	@$(call touch)

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------
QSECUREFSM_PATH	:= PATH=$(CROSS_PATH)
QSECUREFSM_ENV 	:= \
	$(CROSS_ENV) \
	pkg_cppflags="-I$(KERNEL_HEADERS_INCLUDE_DIR) $(CROSS_CPPFLAGS)"

# Build in the platform-XXXX/build-<host|target> directory
QSECUREFSM_MAKEVARS += -C $(QSECUREFSM_DIR)


# Location of source directory used by vpath
QSECUREFSM_MAKEVARS += MAKESDIR=$(QSECUREFSM_MAKESDIR)
QSECUREFSM_MAKEVARS += LIBVER=$(QSECUREFSM_LIBVER)
QSECUREFSM_MAKEVARS += LIBMAJOR=$(QSECUREFSM_LIBMAJOR)
QSECUREFSM_MAKEVARS += $(PARALLELMFLAGS)

$(STATEDIR)/qsecurefsm.prepare:
	@$(call targetinfo)
	@$(call touch)

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------
$(STATEDIR)/qsecurefsm.compile:
	@$(call targetinfo)
ifneq ($(wildcard $(QSECUREFSM_SRCDIR)),)
	mkdir -p $(QSECUREFSM_DIR)
	$(QSECUREFSM_ENV) $(QSECUREFSM_PATH) $(MAKE) $(QSECUREFSM_MAKEVARS) -f $(QSECUREFSM_API_SRCDIR)/Makefile OBJDIR=$(QSECUREFSM_DIR) SRCDIR=$(QSECUREFSM_API_SRCDIR)
	$(QSECUREFSM_ENV) $(QSECUREFSM_PATH) $(MAKE) $(QSECUREFSM_MAKEVARS) -f $(QSECUREFSM_IKE_SRCDIR)/Makefile OBJDIR=$(QSECUREFSM_DIR) SRCDIR=$(QSECUREFSM_IKE_SRCDIR)
ifeq "$(PTXCONF_QSECURE_IKE_TEST_APP)" "y"
	$(QSECUREFSM_ENV) $(QSECUREFSM_PATH) $(MAKE) $(QSECUREFSM_MAKEVARS) -f $(QSECUREFSM_IKE_SRCDIR)/testApp/Makefile OBJDIR=$(QSECUREFSM_DIR) SRCDIR=$(QSECUREFSM_IKE_SRCDIR)/testApp
endif

endif
	@$(call touch)

# ----------------------------------------------------------------------------
# Install
# ----------------------------------------------------------------------------

$(STATEDIR)/qsecurefsm.install:
	@$(call targetinfo)
ifneq ($(wildcard $(QSECUREFSM_SRCDIR)),)
# include copies to sysroot
	cp -f $(QSECUREFSM_IKE_SRCDIR)/include/*.h $(PTXCONF_SYSROOT_TARGET)/include
	cp -f $(QSECUREFSM_API_SRCDIR)/include/*.h $(PTXCONF_SYSROOT_TARGET)/include
	cp -f \
	  $(QSECUREFSM_DIR)/lib/libQsecureIkeApi.so \
	  $(PTXCONF_SYSROOT_TARGET)/lib/libQsecureIkeApi.so.$(QSECUREFSM_LIBVER)
	ln -sf \
	  $(PTXCONF_SYSROOT_TARGET)/lib/libQsecureIkeApi.so.$(QSECUREFSM_LIBVER) \
	  $(PTXCONF_SYSROOT_TARGET)/lib/libQsecureIkeApi.so.$(QSECUREFSM_LIBMAJOR)
	ln -sf \
	  $(PTXCONF_SYSROOT_TARGET)/lib/libQsecureIkeApi.so.$(QSECUREFSM_LIBMAJOR) \
	  $(PTXCONF_SYSROOT_TARGET)/lib/libQsecureIkeApi.so
	cp -f \
	  $(QSECUREFSM_DIR)/lib/libQsecureFsmApi.so \
	  $(PTXCONF_SYSROOT_TARGET)/lib/libQsecureFsmApi.so.$(QSECUREFSM_LIBVER)
	ln -sf \
	  $(PTXCONF_SYSROOT_TARGET)/lib/libQsecureFsmApi.so.$(QSECUREFSM_LIBVER) \
	  $(PTXCONF_SYSROOT_TARGET)/lib/libQsecureFsmApi.so.$(QSECUREFSM_LIBMAJOR)
	ln -sf \
	  $(PTXCONF_SYSROOT_TARGET)/lib/libQsecureFsmApi.so.$(QSECUREFSM_LIBMAJOR) \
	  $(PTXCONF_SYSROOT_TARGET)/lib/libQsecureFsmApi.so
endif
	@$(call touch)

# ----------------------------------------------------------------------------
# Target-Install
# ----------------------------------------------------------------------------

$(STATEDIR)/qsecurefsm.targetinstall:
	@$(call targetinfo)

	@$(call install_init, qsecurefsm)
	@$(call install_fixup, qsecurefsm,PACKAGE,qsecurefsm)
	@$(call install_fixup, qsecurefsm,PRIORITY,optional)
	@$(call install_fixup, qsecurefsm,VERSION,$(QSECUREFSM_VERSION))
	@$(call install_fixup, qsecurefsm,SECTION,base)
	@$(call install_fixup, qsecurefsm,AUTHOR,"QTI")
	@$(call install_fixup, qsecurefsm,DEPENDS,)
	@$(call install_fixup, qsecurefsm,DESCRIPTION,missing)

ifneq ($(wildcard $(QSECUREFSM_SRCDIR)),)

	@$(call install_copy, qsecurefsm, 0, 0, 0644, \
	  $(QSECUREFSM_DIR)/lib/libQsecureIkeApi.so, \
	  $(PTXCONF_QCOM_LIB_INSTALL_PATH)/libQsecureIkeApi.so.$(QSECUREFSM_LIBVER))
	@$(call install_link, qsecurefsm, \
	  libQsecureIkeApi.so.$(QSECUREFSM_LIBVER), \
	  $(PTXCONF_QCOM_LIB_INSTALL_PATH)/libQsecureIkeApi.so.$(QSECUREFSM_LIBMAJOR))
	@$(call install_link, qsecurefsm, \
	  libQsecureIkeApi.so.$(QSECUREFSM_LIBMAJOR), \
	  $(PTXCONF_QCOM_LIB_INSTALL_PATH)/libQsecureIkeApi.so)
	@$(call install_copy, qsecurefsm, 0, 0, 0644, \
	  $(QSECUREFSM_DIR)/lib/libQsecureFsmApi.so, \
	  $(PTXCONF_QCOM_LIB_INSTALL_PATH)/libQsecureFsmApi.so.$(QSECUREFSM_LIBVER))
	@$(call install_link, qsecurefsm, \
	  libQsecureFsmApi.so.$(QSECUREFSM_LIBVER), \
	  $(PTXCONF_QCOM_LIB_INSTALL_PATH)/libQsecureFsmApi.so.$(QSECUREFSM_LIBMAJOR))
	@$(call install_link, qsecurefsm, \
	  libQsecureFsmApi.so.$(QSECUREFSM_LIBMAJOR), \
	  $(PTXCONF_QCOM_LIB_INSTALL_PATH)/libQsecureFsmApi.so)
ifeq "$(PTXCONF_QSECURE_IKE_TEST_APP)" "y"
	@$(call install_copy, qsecurefsm, 0, 0, 0755, $(QSECUREFSM_DIR)/qsecure_ike_testApp, $(PTXCONF_QCOM_TEST_INSTALL_PATH)/qsecure_ike_testApp)
endif

endif
	@$(call install_finish, qsecurefsm)

	@$(call touch)

# ----------------------------------------------------------------------------
# Clean
# ----------------------------------------------------------------------------

qsecurefsm_clean:
	rm -rf $(STATEDIR)/qsecurefsm.*
	rm -rf $(PKGDIR)/*qsecurefsm_*
	rm -rf $(QSECUREFSM_DIR)

# vim: syntax=make
