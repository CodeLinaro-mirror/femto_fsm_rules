# We provide this package
HOST_PACKAGES-$(PTXCONF_HOST_SYSTEM_CORE_LIBSPARSE) += host-system-core-libsparse

# Paths and names
HOST_SYSTEM_CORE_LIBSPARSE_VERSION := 1.0
HOST_SYSTEM_CORE_LIBSPARSE         := \
	system/core/libsparse-$(HOST_SYSTEM_CORE_LIBSPARSE_VERSION)
# path to directory containing source files
HOST_SYSTEM_CORE_LIBSPARSE_SRCDIR  := \
	$(PTXDIST_WORKSPACE)/opensource/system/core/libsparse
HOST_SYSTEM_CORE_LIBSPARSE_URL     := \
	file://$(HOST_SYSTEM_CORE_LIBSPARSE_SRCDIR)
HOST_SYSTEM_CORE_LIBSPARSE_DIR     := \
	$(HOST_BUILDDIR)/$(HOST_SYSTEM_CORE_LIBSPARSE)

# ----------------------------------------------------------------------------
# Extract
# ----------------------------------------------------------------------------
$(STATEDIR)/host-system-core-libsparse.extract:
	@$(call targetinfo)
	mkdir -p $(HOST_SYSTEM_CORE_LIBSPARSE_DIR)
	@$(call touch)

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------
LIBSPARSE_SRC := backed_block.c output_file.c sparse.c sparse_crc32.c \
	sparse_err.c sparse_read.c
LIBSPARSE_CFLAGS := \
	$(patsubst -Wno-unused-but-set-variable,,\
		$(patsubst -Werror,,$(QCT_CFLAGS))) \
	-I$(HOST_SYSTEM_CORE_LIBSPARSE_SRCDIR)/include
LIBSPARSE_MK := $(HOST_SYSTEM_CORE_LIBSPARSE_DIR)/Makefile
LIBSPARSE_LDFLAGS := -L$(PTXCONF_SYSROOT_HOST)/lib
LIBSPARSE_LDLIBS := -lz

$(STATEDIR)/host-system-core-libsparse.prepare:
	@$(call targetinfo)
	@echo 'CFLAGS += $(LIBSPARSE_CFLAGS)' > $(LIBSPARSE_MK)
	@echo 'LDFLAGS += $(LIBSPARSE_LDFLAGS)' >> $(LIBSPARSE_MK)
	@echo 'LDLIBS += $(LIBSPARSE_LDLIBS)' >> $(LIBSPARSE_MK)
	@echo '' >> $(LIBSPARSE_MK)
	@echo 'vpath %.c $(HOST_SYSTEM_CORE_LIBSPARSE_SRCDIR)' >> $(LIBSPARSE_MK)
	@echo '' >> $(LIBSPARSE_MK)
	@echo 'libsparse_src_files := $(LIBSPARSE_SRC)' >>  $(LIBSPARSE_MK)
	@echo 'libsparse_src_obj := $$(libsparse_src_files:.c=.o)' >>  $(LIBSPARSE_MK)
	@echo 'all: libsparse.a' >> $(LIBSPARSE_MK)
	@echo '' >> $(LIBSPARSE_MK)
	@echo 'libsparse.a: $$(libsparse_src_obj)' >> $(LIBSPARSE_MK)
	@echo '	$$(AR) crsP $$@ $$^' >> $(LIBSPARSE_MK)
	@$(call touch)

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------
HOST_SYSTEM_CORE_LIBSPARSE_PATH = PATH=$(HOST_PATH)
HOST_SYSTEM_CORE_LIBSPARSE_MAKE_ENV = $(HOST_ENV)

# ----------------------------------------------------------------------------
# Install
# ----------------------------------------------------------------------------
$(STATEDIR)/host-system-core-libsparse.install:
	@$(call targetinfo)
	@install -v -d -m0755 $(HOST_SYSTEM_CORE_LIBSPARSE_PKGDIR)/lib \
		$(HOST_SYSTEM_CORE_LIBSPARSE_PKGDIR)/include/sparse
	@install -v -m0644 $(HOST_SYSTEM_CORE_LIBSPARSE_DIR)/libsparse.a \
		$(HOST_SYSTEM_CORE_LIBSPARSE_PKGDIR)/lib/
	@install -v -m0644 $(HOST_SYSTEM_CORE_LIBSPARSE_SRCDIR)/include/sparse/*.h \
		$(HOST_SYSTEM_CORE_LIBSPARSE_PKGDIR)/include/sparse/
	@$(call touch)

# vim: syntax=make
