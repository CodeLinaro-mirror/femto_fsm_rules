# We provide this package
PACKAGES-$(PTXCONF_SYSTEM_CORE_LIBSPARSE) += system-core-libsparse

# Paths and names
SYSTEM_CORE_LIBSPARSE_VERSION := 1.0
SYSTEM_CORE_LIBSPARSE         := \
	system/core/libsparse-$(SYSTEM_CORE_LIBSPARSE_VERSION)
SYSTEM_CORE_LIBSPARSE_SRCDIR  := \
	$(PTXDIST_WORKSPACE)/opensource/system/core/libsparse
SYSTEM_CORE_LIBSPARSE_URL     := file://$(SYSTEM_CORE_LIBSPARSE_SRCDIR)
SYSTEM_CORE_LIBSPARSE_DIR     := $(BUILDDIR)/$(SYSTEM_CORE_LIBSPARSE)

# ----------------------------------------------------------------------------
# Extract
# ----------------------------------------------------------------------------
$(STATEDIR)/system-core-libsparse.extract:
	@$(call targetinfo)
	mkdir -p $(SYSTEM_CORE_LIBSPARSE_DIR)
	@$(call touch)

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------
LIBSPARSE_SRC := backed_block.c sparse.c sparse_crc32.c sparse_err.c \
	sparse_read.c output_file.c
LIBSPARSE_CFLAGS := \
	-I$(SYSTEM_CORE_LIBSPARSE_SRCDIR) \
	-I$(SYSTEM_CORE_LIBSPARSE_SRCDIR)/include
LIBSPARSE_MK := $(SYSTEM_CORE_LIBSPARSE_DIR)/Makefile
LIBSPARSE_LDFLAGS := -L$(PTXCONF_SYSROOT_TARGET)/lib
LIBSPARSE_LDLIBS := -lz

ifeq "$(PTXCONF_SYSTEM_CORE_SIMG2IMG)" "y"
SIMG2IMG_SRC := simg2img.c
SIMG2IMG_CFLAGS := \
	-I$(SYSTEM_CORE_LIBSPARSE_SRCDIR) \
	-I$(SYSTEM_CORE_LIBSPARSE_SRCDIR)/include

SIMG2IMG_LDFLAGS := \
	-L$(PTXCONF_SYSROOT_HOST)/lib \
	-L$(SYSTEM_CORE_LIBSPARSE_DIR)
SIMG2IMG_LDLIBS := -lsparse -lz
endif

$(STATEDIR)/system-core-libsparse.prepare:
	@$(call targetinfo)
	@echo 'CFLAGS += $(LIBSPARSE_CFLAGS)' > $(LIBSPARSE_MK)
	@echo 'LDFLAGS += $(LIBSPARSE_LDFLAGS)' >> $(LIBSPARSE_MK)
	@echo 'LDLIBS += $(LIBSPARSE_LDLIBS)' >> $(LIBSPARSE_MK)
	@echo '' >> $(LIBSPARSE_MK)
	@echo 'vpath %.c $(SYSTEM_CORE_LIBSPARSE_SRCDIR)' >> $(LIBSPARSE_MK)
	@echo '' >> $(LIBSPARSE_MK)
	@echo 'libsparse_src_files := $(LIBSPARSE_SRC)' >>  $(LIBSPARSE_MK)
	@echo 'libsparse_src_obj := $$(libsparse_src_files:.c=.o)' >>  $(LIBSPARSE_MK)
	@echo 'all: libsparse.a' >> $(LIBSPARSE_MK)
	@echo '' >> $(LIBSPARSE_MK)
	@echo 'libsparse.a: $$(libsparse_src_obj)' >> $(LIBSPARSE_MK)
	@echo '	$$(AR) crsP $$@ $$^' >> $(LIBSPARSE_MK)
	@echo '' >> $(LIBSPARSE_MK)
ifeq "$(PTXCONF_SYSTEM_CORE_SIMG2IMG)" "y"
	@echo 'simg2img_src_files := $(SIMG2IMG_SRC)' >>  $(LIBSPARSE_MK)
	@echo 'simg2img_src_obj := $$(simg2img_src_files:.c=.o)' >>  $(LIBSPARSE_MK)
	@echo 'all: simg2img' >> $(LIBSPARSE_MK)
	@echo '' >> $(LIBSPARSE_MK)
	@echo 'simg2img: libsparse.a $$(simg2img_src_obj)' >> $(LIBSPARSE_MK)
	@echo '' >> $(LIBSPARSE_MK)
	@echo '$$(simg2img_src_obj): LDFLAGS=$(SIMG2IMG_LDFLAGS) LDLIBS=$(SIMG2IMG_LDLIBS)' >> $(LIBSPARSE_MK)
endif
	@$(call touch)

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------
SYSTEM_CORE_LIBSPARSE_PATH = PATH=$(CROSS_PATH)
SYSTEM_CORE_LIBSPARSE_MAKE_ENV = $(CROSS_ENV)

# ----------------------------------------------------------------------------
# Install
# ----------------------------------------------------------------------------
$(STATEDIR)/system-core-libsparse.install:
	@$(call targetinfo)
	@install -v -m0755 -d $(SYSTEM_CORE_LIBSPARSE_PKGDIR)/lib \
		$(SYSTEM_CORE_LIBSPARSE_PKGDIR)/include/sparse
	@install -v -m0644 $(SYSTEM_CORE_LIBSPARSE_DIR)/libsparse.a \
		$(SYSTEM_CORE_LIBSPARSE_PKGDIR)/lib/
	@install -v -m0644 $(SYSTEM_CORE_LIBSPARSE_SRCDIR)/include/sparse/*.h \
		$(SYSTEM_CORE_LIBSPARSE_PKGDIR)/include/sparse/
ifeq "$(PTXCONF_SYSTEM_CORE_SIMG2IMG)" "y"
	@install -v -m0755 -d $(SYSTEM_CORE_LIBSPARSE_PKGDIR)/usr/sbin
	@install -v -m0755 $(SYSTEM_CORE_LIBSPARSE_DIR)/simg2img \
		$(SYSTEM_CORE_LIBSPARSE_PKGDIR)/usr/sbin/
endif
	@$(call touch)

# ----------------------------------------------------------------------------
# Target-Install
# ----------------------------------------------------------------------------
$(STATEDIR)/system-core-libsparse.targetinstall:
	@$(call targetinfo)
	@$(call install_init,  system-core-libsparse)
	@$(call install_fixup, system-core-libsparse,PRIORITY,optional)
	@$(call install_fixup, system-core-libsparse,SECTION,base)
	@$(call install_fixup, system-core-libsparse,AUTHOR,missing)
	@$(call install_fixup, system-core-libsparse,DESCRIPTION,missing)
ifeq "$(PTXCONF_SYSTEM_CORE_SIMG2IMG)" "y"
	@$(call install_copy, system-core-libsparse , 0, 0, 0755, -, \
		/usr/sbin/simg2img)
endif
	@$(call install_finish, system-core-libsparse)
	@$(call touch)

# vim: syntax=make
