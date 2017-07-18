# We provide this package
HOST_PACKAGES-$(PTXCONF_HOST_LIBSELINUX) += host-libselinux

# Paths and names
HOST_LIBSELINUX_VERSION := 1.0
HOST_LIBSELINUX_MD5     := none
HOST_LIBSELINUX         := libselinux-$(HOST_LIBSELINUX_VERSION)
# path to directory containing source files
HOST_LIBSELINUX_SRCDIR  := $(PTXDIST_WORKSPACE)/opensource/libselinux
HOST_LIBSELINUX_URL     := file://$(HOST_LIBSELINUX_SRCDIR)
HOST_LIBSELINUX_DIR     := $(HOST_BUILDDIR)/$(HOST_LIBSELINUX)

# Explicitly set HOST_LIBSELINUX_SOURCE, otherwise it will use the value
# of LIBSELINUX_SOURCE and download the tarball.
HOST_LIBSELINUX_SOURCE  :=


# ----------------------------------------------------------------------------
# Extract
# ----------------------------------------------------------------------------

$(STATEDIR)/host-libselinux.extract:
	@$(call targetinfo)
	mkdir -p $(HOST_LIBSELINUX_DIR)
	@$(call touch)

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------
HOST_LIBSELINUX_MK := $(HOST_LIBSELINUX_DIR)/Makefile

$(STATEDIR)/host-libselinux.prepare:
	@$(call targetinfo)
	@echo 'CC = $(HOSTCC)' > $(HOST_LIBSELINUX_MK)
	@echo 'AR = ar' >> $(HOST_LIBSELINUX_MK)
	@echo '' >> $(HOST_LIBSELINUX_MK)
	@echo 'CFLAGS += -O2 -Wall -g -I$$(SRCDIR)/include' >> $(HOST_LIBSELINUX_MK)
	@echo '' >> $(HOST_LIBSELINUX_MK)
	@echo 'vpath %.c $$(SRCDIR)/src' >> $(HOST_LIBSELINUX_MK)
	@echo 'vpath %.h $$(SRCDIR)/include' >> $(HOST_LIBSELINUX_MK)
	@echo '' >> $(HOST_LIBSELINUX_MK)
	@echo 'libselinux_src_files := callbacks.c check_context.c freecon.c init.c label.c label_file.c label_android_property.c' >> $(HOST_LIBSELINUX_MK)
	@echo '' >> $(HOST_LIBSELINUX_MK)
	@echo 'libselinux_src_obj := $$(libselinux_src_files:.c=.o)' >>  $(HOST_LIBSELINUX_MK)
	@echo '' >> $(HOST_LIBSELINUX_MK)
	@echo '' >> $(HOST_LIBSELINUX_MK)
	@echo 'all: libselinux.a' >> $(HOST_LIBSELINUX_MK)
	@echo '' >> $(HOST_LIBSELINUX_MK)
	@echo 'libselinux.a: $$(libselinux_src_obj)' >> $(HOST_LIBSELINUX_MK)
	@echo '	$$(AR) crsP $$@ $$^' >> $(HOST_LIBSELINUX_MK)
	@echo '' >> $(HOST_LIBSELINUX_MK)
	@$(call touch)

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------
HOST_LIBSELINUX_PATH = PATH=$(HOST_PATH)
HOST_LIBSELINUX_MAKE_ENV = $(HOST_ENV) SRCDIR=$(HOST_LIBSELINUX_SRCDIR)
HOST_LIBSELINUX_MAKE_OPT := -f $(HOST_LIBSELINUX_MK)

# ----------------------------------------------------------------------------
# Install
# ----------------------------------------------------------------------------

$(STATEDIR)/host-libselinux.install:
	@$(call targetinfo)
	@install -v -m0755 -d $(HOST_LIBSELINUX_PKGDIR)/lib \
		$(HOST_LIBSELINUX_PKGDIR)/include/selinux
	@install -v -m0644 $(HOST_LIBSELINUX_DIR)/libselinux.a \
		$(HOST_LIBSELINUX_PKGDIR)/lib/
	@install -v -m0644 $(HOST_LIBSELINUX_SRCDIR)/include/selinux/* \
		$(HOST_LIBSELINUX_PKGDIR)/include/selinux/
	@$(call touch)

# vim: syntax=make
