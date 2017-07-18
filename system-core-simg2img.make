# We provide this package
PACKAGES-$(PTXCONF_SYSTEM_CORE_SIMG2IMG) += system-core-simg2img

# Paths and names
SYSTEM_CORE_SIMG2IMG_VERSION := 1.0
SYSTEM_CORE_SIMG2IMG := \
	system/core/simg2img-$(SYSTEM_CORE_SIMG2IMG_VERSION)
# path to directory containing source files
SYSTEM_CORE_SIMG2IMG_SRCDIR := \
	$(PTXDIST_WORKSPACE)/opensource/system/core/libsparse
SYSTEM_CORE_SIMG2IMG_URL := file://$(SYSTEM_CORE_SIMG2IMG_SRCDIR)
SYSTEM_CORE_SIMG2IMG_DIR := $(BUILDDIR)/$(SYSTEM_CORE_SIMG2IMG)

# ----------------------------------------------------------------------------
# Extract
# ----------------------------------------------------------------------------
$(STATEDIR)/system-core-simg2img.extract:
	@$(call targetinfo)
	mkdir -p $(SYSTEM_CORE_SIMG2IMG_DIR)
	@$(call touch)

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------
SIMG2IMG_SRC := backed_block.c simg2img.c sparse.c sparse_crc32.c sparse_err.c \
	sparse_read.c output_file.c
SIMG2IMG_MK := $(SYSTEM_CORE_SIMG2IMG_DIR)/Makefile
SIMG2IMG_CFLAGS := \
	-I$(SYSTEM_CORE_SIMG2IMG_SRCDIR)/include/ \
	-I$(SYSTEM_CORE_SIMG2IMG_SRCDIR)/../../extras/ext4_utils
SIMG2IMG_LDLIBS = -lm -lz

$(STATEDIR)/system-core-simg2img.prepare:
	@$(call targetinfo)
	@echo 'CFLAGS += $(SIMG2IMG_CFLAGS)' > $(SIMG2IMG_MK)
	@echo 'LDFLAGS += $(SIMG2IMG_LDFLAGS)' >> $(SIMG2IMG_MK)
	@echo 'LDLIBS += $(SIMG2IMG_LDLIBS)' >> $(SIMG2IMG_MK)
	@echo '' >> $(SIMG2IMG_MK)
	@echo 'vpath %.c $(SYSTEM_CORE_SIMG2IMG_SRCDIR)' >> $(SIMG2IMG_MK)
	@echo '' >> $(SIMG2IMG_MK)
	@echo 'all: simg2img' >> $(SIMG2IMG_MK)
	@echo '' >> $(SIMG2IMG_MK)
	@echo 'simg2img: $(SIMG2IMG_SRC)' >> $(SIMG2IMG_MK)
	@echo '	$$(CC) $$(CFLAGS) $$(LDFLAGS) -o $$@ $$^ $$(LDLIBS)' >> $(SIMG2IMG_MK)
	@$(call touch)

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------
SYSTEM_CORE_SIMG2IMG_PATH = PATH=$(CROSS_PATH)
SYSTEM_CORE_SIMG2IMG_MAKE_ENV = $(CROSS_ENV)

# ----------------------------------------------------------------------------
# Install
# ----------------------------------------------------------------------------
$(STATEDIR)/system-core-simg2img.install:
	@$(call targetinfo)
	@install -v -m0755 -d $(SYSTEM_CORE_SIMG2IMG_PKGDIR)/usr/sbin
	@install -v -m0755 $(SYSTEM_CORE_SIMG2IMG_DIR)/simg2img \
		$(SYSTEM_CORE_SIMG2IMG_PKGDIR)/usr/sbin/
	@$(call touch)

# ----------------------------------------------------------------------------
# Target-Install
# ----------------------------------------------------------------------------
$(STATEDIR)/system-core-simg2img.targetinstall:
	@$(call targetinfo)
	@$(call install_init,  system-core-simg2img)
	@$(call install_fixup, system-core-simg2img,PRIORITY,optional)
	@$(call install_fixup, system-core-simg2img,SECTION,base)
	@$(call install_fixup, system-core-simg2img,AUTHOR,missing)
	@$(call install_fixup, system-core-simg2img,DESCRIPTION,missing)
	@$(call install_copy, system-core-simg2img , 0, 0, 0755, -, \
		/usr/sbin/simg2img)
	@$(call install_finish, system-core-simg2img)
	@$(call touch)

# vim: syntax=make
