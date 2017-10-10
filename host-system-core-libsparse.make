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
HOST_LIBSPARSE_SRC := backed_block.c output_file.c sparse.c sparse_crc32.c \
	sparse_err.c sparse_read.c
HOST_LIBSPARSE_CFLAGS := \
	$(patsubst -Wno-unused-but-set-variable,,\
		$(patsubst -Werror,,$(QCT_CFLAGS))) \
	-I$(HOST_SYSTEM_CORE_LIBSPARSE_SRCDIR)/include
HOST_LIBSPARSE_MK := $(HOST_SYSTEM_CORE_LIBSPARSE_DIR)/Makefile
HOST_LIBSPARSE_LDFLAGS := -L$(PTXCONF_SYSROOT_HOST)/lib
HOST_LIBSPARSE_LDLIBS := -lz

ifeq "$(PTXCONF_HOST_SYSTEM_CORE_IMG2SIMG)" "y"
HOST_IMG2SIMG_SRC := img2simg.c
HOST_IMG2SIMG_CFLAGS := \
	$(patsubst -Wno-unused-but-set-variable,,\
		$(patsubst -Werror,,$(QCT_CFLAGS))) \
	-I$(HOST_SYSTEM_CORE_LIBSPARSE_SRCDIR)/include

HOST_IMG2SIMG_LDFLAGS := \
	-L$(PTXCONF_SYSROOT_HOST)/lib \
	-L$(HOST_SYSTEM_CORE_LIBSPARSE_DIR)
HOST_IMG2SIMG_LDLIBS := -lsparse -lz
endif

$(STATEDIR)/host-system-core-libsparse.prepare:
	@$(call targetinfo)
	@echo 'CFLAGS += $(HOST_LIBSPARSE_CFLAGS)' > $(HOST_LIBSPARSE_MK)
	@echo 'LDFLAGS += $(HOST_LIBSPARSE_LDFLAGS)' >> $(HOST_LIBSPARSE_MK)
	@echo 'LDLIBS += $(HOST_LIBSPARSE_LDLIBS)' >> $(HOST_LIBSPARSE_MK)
	@echo '' >> $(HOST_LIBSPARSE_MK)
	@echo 'vpath %.c $(HOST_SYSTEM_CORE_LIBSPARSE_SRCDIR)' >> $(HOST_LIBSPARSE_MK)
	@echo '' >> $(HOST_LIBSPARSE_MK)
	@echo 'libsparse_src_files := $(HOST_LIBSPARSE_SRC)' >>  $(HOST_LIBSPARSE_MK)
	@echo 'libsparse_src_obj := $$(libsparse_src_files:.c=.o)' >>  $(HOST_LIBSPARSE_MK)
	@echo 'all: libsparse.a' >> $(HOST_LIBSPARSE_MK)
	@echo '' >> $(HOST_LIBSPARSE_MK)
	@echo 'libsparse.a: $$(libsparse_src_obj)' >> $(HOST_LIBSPARSE_MK)
	@echo '	$$(AR) crsP $$@ $$^' >> $(HOST_LIBSPARSE_MK)
	@echo '' >> $(HOST_LIBSPARSE_MK)
ifeq "$(PTXCONF_HOST_SYSTEM_CORE_IMG2SIMG)" "y"
	@echo 'img2simg_src_files := $(HOST_IMG2SIMG_SRC)' >>  $(HOST_LIBSPARSE_MK)
	@echo 'img2simg_src_obj := $$(img2simg_src_files:.c=.o)' >>  $(HOST_LIBSPARSE_MK)
	@echo 'all: img2simg' >> $(HOST_LIBSPARSE_MK)
	@echo '' >> $(HOST_LIBSPARSE_MK)
	@echo 'img2simg: libsparse.a $$(img2simg_src_obj)' >> $(HOST_LIBSPARSE_MK)
	@echo '' >> $(HOST_LIBSPARSE_MK)
	@echo '$$(img2simg_src_obj): LDFLAGS=$(HOST_IMG2SIMG_LDFLAGS) LDLIBS=$(HOST_IMG2SIMG_LDLIBS)' >> $(HOST_LIBSPARSE_MK)
endif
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
	@install -v -m0755 -d $(HOST_SYSTEM_CORE_LIBSPARSE_PKGDIR)/lib \
		$(HOST_SYSTEM_CORE_LIBSPARSE_PKGDIR)/include/sparse
	@install -v -m0644 $(HOST_SYSTEM_CORE_LIBSPARSE_DIR)/libsparse.a \
		$(HOST_SYSTEM_CORE_LIBSPARSE_PKGDIR)/lib/
	@install -v -m0644 $(HOST_SYSTEM_CORE_LIBSPARSE_SRCDIR)/include/sparse/*.h \
		$(HOST_SYSTEM_CORE_LIBSPARSE_PKGDIR)/include/sparse/
ifeq "$(PTXCONF_HOST_SYSTEM_CORE_IMG2SIMG)" "y"
	@install -v -m0755 -d $(HOST_SYSTEM_CORE_LIBSPARSE_PKGDIR)/bin
	@install -v -m0755 $(HOST_SYSTEM_CORE_LIBSPARSE_DIR)/img2simg \
		$(HOST_SYSTEM_CORE_LIBSPARSE_PKGDIR)/bin/
endif
	@$(call touch)

# vim: syntax=make
