PACKAGES-$(PTXCONF_QSECUREFSM) += qsecurefsm
QTI_PACKAGES-$(PTXCONF_QSECUREFSM) += qsecurefsm

QSECUREFSM_VERSION := 1.0.0
QSECUREFSM_SRCDIR  := $(PTXDIST_WORKSPACE)/opensource/qsecurefsm

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------
QSECUREFSM_EXTRA_ENV += \
	pkg_cppflags="-I$(KERNEL_HEADERS_INCLUDE_DIR) $(CROSS_CPPFLAGS)"

ifeq "$(PTXCONF_QSECURE_IKE_TEST_APP)" "y"
QSECUREFSM_EXTRA_ENV += BUILD_TEST=y
endif

# ----------------------------------------------------------------------------
# Target-Install
# ----------------------------------------------------------------------------
ifeq "$(PTXCONF_QSECURE_IKE_TEST_APP)" "y"
QSECUREFSM_PATHS := $(PTXCONF_QCOM_TEST_INSTALL_PATH)
endif
QSECUREFSM_LIBS := libQsecureIkeApi libQsecureFsmApi

# vim: syntax=make
