# We provide this package
HOST_PACKAGES-$(PTXCONF_HOST_LIBSELINUX) += host-libselinux

# Paths and names
HOST_LIBSELINUX_VERSION := 1.0
HOST_LIBSELINUX_MD5     := none
HOST_LIBSELINUX         := libselinux-$(HOST_LIBSELINUX_VERSION)
# path to directory containing source files
HOST_LIBSELINUX_SRCDIR  := $(PTXDIST_WORKSPACE)/../opensource/libselinux
HOST_LIBSELINUX_URL     := file://$(HOST_LIBSELINUX_SRCDIR)
HOST_LIBSELINUX_DIR     := $(HOST_BUILDDIR)/$(HOST_LIBSELINUX)

# Explicitly set HOST_LIBSELINUX_SOURCE, otherwise it will use the value
# of LIBSELINUX_SOURCE and download the tarball.
HOST_LIBSELINUX_SOURCE  :=

LIBSELINUX_MK = $(HOST_LIBSELINUX_DIR)/Makefile

# ----------------------------------------------------------------------------
# Extract
# ----------------------------------------------------------------------------

$(STATEDIR)/host-libselinux.extract:
	@$(call targetinfo, $@)
	mkdir -p $(HOST_LIBSELINUX_DIR)
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------

HOST_LIBSELINUX_MAKEVARS += $(PARALLELMFLAGS)

$(STATEDIR)/host-libselinux.prepare:
	@$(call targetinfo, $@)
	@echo 'CC = $(HOSTCC)' > $(LIBSELINUX_MK)
	@echo 'AR = ar' >> $(LIBSELINUX_MK)
	@echo '' >> $(LIBSELINUX_MK)
	@echo 'CFLAGS += -O2 -Wall -g -I$$(SRCDIR)/include' >> $(LIBSELINUX_MK)
	@echo '' >> $(LIBSELINUX_MK)
	@echo 'vpath %.c $$(SRCDIR)/src' >> $(LIBSELINUX_MK)
	@echo 'vpath %.h $$(SRCDIR)/include' >> $(LIBSELINUX_MK)
	@echo '' >> $(LIBSELINUX_MK)
	@echo 'libselinux_src_files := callbacks.c check_context.c freecon.c init.c label.c label_file.c label_android_property.c' >> $(LIBSELINUX_MK)
	@echo '' >> $(LIBSELINUX_MK)
	@echo 'libselinux_src_obj := $$(libselinux_src_files:.c=.o)' >>  $(LIBSELINUX_MK)
	@echo '' >> $(LIBSELINUX_MK)
	@echo '' >> $(LIBSELINUX_MK)
	@echo 'all: libselinux.a' >> $(LIBSELINUX_MK)
	@echo '' >> $(LIBSELINUX_MK)
	@echo 'libselinux.a: $$(libselinux_src_obj)' >> $(LIBSELINUX_MK)
	@echo '	$$(AR) crsP $$@ $$^' >> $(LIBSELINUX_MK)
	@echo '' >> $(LIBSELINUX_MK)
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------

$(STATEDIR)/host-libselinux.compile:
	@$(call targetinfo, $@)
	$(HOST_LIBSELINUX_PATH) $(MAKE) -C $(HOST_LIBSELINUX_DIR) SRCDIR=$(HOST_LIBSELINUX_SRCDIR) $(HOST_LIBSELINUX_MAKEVARS)
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Install
# ----------------------------------------------------------------------------

$(STATEDIR)/host-libselinux.install:
	@$(call targetinfo, $@)
	@-cp -f $(HOST_LIBSELINUX_DIR)/libselinux.a $(PTXCONF_SYSROOT_HOST)/lib
	@mkdir -p $(PTXCONF_SYSROOT_HOST)/include/selinux
	@-cp -f $(HOST_LIBSELINUX_SRCDIR)/include/selinux/* \
		$(PTXCONF_SYSROOT_HOST)/include/selinux/
	@$(call touch, $@)

