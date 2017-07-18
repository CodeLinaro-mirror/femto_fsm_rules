# We provide this package
HOST_PACKAGES-$(PTXCONF_HOST_SYSTEM_CORE_LIBZIPFILE) += host-system-core-libzipfile

# Paths and names
HOST_SYSTEM_CORE_LIBZIPFILE_VERSION := 1.0
HOST_SYSTEM_CORE_LIBZIPFILE         := \
	system/core/libzipfile-$(HOST_SYSTEM_CORE_LIBZIPFILE_VERSION)
# path to directory containing source files
HOST_SYSTEM_CORE_LIBZIPFILE_SRCDIR  := \
	$(PTXDIST_WORKSPACE)/opensource/system/core/libzipfile
HOST_SYSTEM_CORE_LIBZIPFILE_URL     := \
	file://$(HOST_SYSTEM_CORE_LIBZIPFILE_SRCDIR)
HOST_SYSTEM_CORE_LIBZIPFILE_DIR     := \
	$(HOST_BUILDDIR)/$(HOST_SYSTEM_CORE_LIBZIPFILE)

# ----------------------------------------------------------------------------
# Extract
# ----------------------------------------------------------------------------
$(STATEDIR)/host-system-core-libzipfile.extract:
	@$(call targetinfo)
	mkdir -p $(HOST_SYSTEM_CORE_LIBZIPFILE_DIR)
	@$(call touch)

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------
LIBZIPFILE_SRC := centraldir.c zipfile.c
LIBZIPFILE_CFLAGS := \
	$(patsubst -Wno-unused-but-set-variable,,\
		$(patsubst -Werror,,$(QCT_CFLAGS))) \
	-I$(HOST_SYSTEM_CORE_LIBZIPFILE_SRCDIR)/../include
LIBZIPFILE_LDFLAGS := -L$(PTXCONF_SYSROOT_HOST)/lib
LIBZIPFILE_LDLIBS := -lz
LIBZIPFILE_MK := $(HOST_SYSTEM_CORE_LIBZIPFILE_DIR)/Makefile

$(STATEDIR)/host-system-core-libzipfile.prepare:
	@$(call targetinfo)
	@echo 'CFLAGS += $(LIBZIPFILE_CFLAGS)' > $(LIBZIPFILE_MK)
	@echo 'LDFLAGS += $(LIBZIPFILE_LDFLAGS)' >> $(LIBZIPFILE_MK)
	@echo 'LDLIBS += $(LIBZIPFILE_LDLIBS)' >> $(LIBZIPFILE_MK)
	@echo '' >> $(LIBZIPFILE_MK)
	@echo 'vpath %.c $(HOST_SYSTEM_CORE_LIBZIPFILE_SRCDIR)' >> $(LIBZIPFILE_MK)
	@echo '' >> $(LIBZIPFILE_MK)
	@echo 'libzipfile_src_files := $(LIBZIPFILE_SRC)' >> $(LIBZIPFILE_MK)
	@echo 'libzipfile_src_obj := $$(libzipfile_src_files:.c=.o)' >> $(LIBZIPFILE_MK)
	@echo 'all: libzipfile.a' >> $(LIBZIPFILE_MK)
	@echo '' >> $(LIBZIPFILE_MK)
	@echo 'libzipfile.a: $$(libzipfile_src_obj)' >> $(LIBZIPFILE_MK)
	@echo '	$$(AR) crsP $$@ $$^' >> $(LIBZIPFILE_MK)
	@$(call touch)

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------
HOST_SYSTEM_CORE_LIBZIPFILE_PATH = PATH=$(HOST_PATH)
HOST_SYSTEM_CORE_LIBZIPFILE_MAKE_ENV = $(HOST_ENV)

# ----------------------------------------------------------------------------
# Install
# ----------------------------------------------------------------------------
$(STATEDIR)/host-system-core-libzipfile.install:
	@$(call targetinfo)
	@install -d -m0755 $(HOST_SYSTEM_CORE_LIBZIPFILE_PKGDIR)/lib \
		$(HOST_SYSTEM_CORE_LIBZIPFILE_PKGDIR)/include/zipfile
	@install -m0644 $(HOST_SYSTEM_CORE_LIBZIPFILE_DIR)/libzipfile.a \
		$(HOST_SYSTEM_CORE_LIBZIPFILE_PKGDIR)/lib/
	@install -m0644 \
		$(HOST_SYSTEM_CORE_LIBZIPFILE_SRCDIR)/../include/zipfile/*.h \
		$(HOST_SYSTEM_CORE_LIBZIPFILE_PKGDIR)/include/zipfile/
	@$(call touch)

# vim: syntax=make
