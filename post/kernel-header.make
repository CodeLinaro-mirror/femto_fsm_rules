#!/usr/bin/make
#
# -*-makefile-*-
#

#
# Override KERNEL_HEADER_URL since we are not downloading vanilla Linux
#
KERNEL_HEADER_SRCDIR := $(KERNEL_SRCDIR)
KERNEL_HEADER_URL    := file://$(KERNEL_HEADER_SRCDIR)

#
# Unset KERNEL_HEADER_SOURCE since it was previously set by default
# ptxdist kernel-header.make
#
KERNEL_HEADER_SOURCE :=

#
# We will create a build directory that kernel-header.compile can use as objdir
#
$(STATEDIR)/kernel-header.extract:
	@$(call targetinfo)
	@mkdir -p $(KERNEL_HEADER_DIR)
	@$(call touch)

#
# Change to source directory but store objects to build directory
#
KERNEL_HEADER_MAKE_OPT += \
	-C$(KERNEL_HEADER_SRCDIR) \
	O=$(KERNEL_HEADER_DIR)

#
# Space separated list of kernel header file names to exclude from installation
#
KERNEL_HEADERS_EXCLUDE := \
	$(call strip,$(call remove_quotes,$(PTXCONF_KERNEL_HDRS_EXCLUDE_LIST)))

$(STATEDIR)/kernel-header.install.post: $(STATEDIR)/kernel-header.exclude

$(STATEDIR)/kernel-header.exclude: $(STATEDIR)/kernel-header.install
	@$(call targetinfo)
	@cd $(KERNEL_HEADER_PKGDIR)/kernel-headers && \
		for hdr in $(KERNEL_HEADERS_EXCLUDE); do \
			find . -name "$$hdr" -print0 | xargs -0 rm -v; \
		done
	@$(call touch)

# vim: syntax=make

