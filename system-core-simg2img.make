# We provide this package
PACKAGES-$(PTXCONF_SYSTEM_CORE_SIMG2IMG) += system-core-simg2img

# Paths and names
SYSTEM_CORE_SIMG2IMG_VERSION := 1.0
SYSTEM_CORE_SIMG2IMG := \
	system/core/simg2img-$(SYSTEM_CORE_SIMG2IMG_VERSION)
# path to directory containing source files
SYSTEM_CORE_SIMG2IMG_SRCDIR := \
	$(PTXDIST_WORKSPACE)/../opensource/system/core/libsparse
SYSTEM_CORE_SIMG2IMG_URL := file://$(SYSTEM_CORE_SIMG2IMG_SRCDIR)
SYSTEM_CORE_SIMG2IMG_DIR := $(BUILDDIR)/$(SYSTEM_CORE_SIMG2IMG)


# ----------------------------------------------------------------------------
# Get
# ----------------------------------------------------------------------------

$(STATEDIR)/system-core-simg2img.get: $(system-core-simg2img_get_deps_default)
	@$(call targetinfo, $@)
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Extract
# ----------------------------------------------------------------------------

system-core-simg2img_extract: $(STATEDIR)/system-core-simg2img.extract

$(STATEDIR)/system-core-simg2img.extract: $(system-core-simg2img_extract_deps_default)
	@$(call targetinfo, $@)
	mkdir -p $(SYSTEM_CORE_SIMG2IMG_DIR)
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------
SYSTEM_CORE_SIMG2IMG_MAKEVARS += $(PARALLELMFLAGS)
SYSTEM_CORE_SIMG2IMG_MAKE_ENV += CC=$(CROSS_PATH)$(CROSS_ENV)

SIMG2IMG_SRC = \
	backed_block.c \
	simg2img.c \
	sparse.c \
	sparse_crc32.c \
	sparse_err.c \
	sparse_read.c \
	output_file.c
SIMG2IMG_MK = $(SYSTEM_CORE_SIMG2IMG_DIR)/Makefile
SIMG2IMG_CFLAGS := \
	-I$(SYSTEM_CORE_SIMG2IMG_SRCDIR)/include/ \
	-I$(SYSTEM_CORE_SIMG2IMG_SRCDIR)/../../extras/ext4_utils
SIMG2IMG_LDLIBS = \
	-lm \
	-lz

system-core-simg2img_prepare: $(STATEDIR)/system-core-simg2img.prepare

$(STATEDIR)/system-core-simg2img.prepare: $(system-core-simg2img_prepare_deps_default)
	@$(call targetinfo, $@)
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
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------

system-core-simg2img_compile: $(STATEDIR)/system-core-simg2img.compile

$(STATEDIR)/system-core-simg2img.compile: $(system-core-simg2img_compile_deps_default)
	@$(call targetinfo, $@)
	$(SYSTEM_CORE_SIMG2IMG_MAKE_ENV) \
		$(SYSTEM_CORE_SIMG2IMG_PATH) $(MAKE) -C \
		$(SYSTEM_CORE_SIMG2IMG_DIR) \
		$(SYSTEM_CORE_SIMG2IMG_MAKEVARS)
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Install
# ----------------------------------------------------------------------------

system-core-simg2img_install: $(STATEDIR)/system-core-simg2img.install

$(STATEDIR)/system-core-simg2img.install: $(system-core-simg2img_install_deps_default)
	@$(call targetinfo, $@)
	@mkdir -p $(PTXCONF_SYSROOT_TARGR)/bin
	@cp -f $(SYSTEM_CORE_SIMG2IMG_DIR)/simg2img \
		$(PTXCONF_SYSROOT_TARGET)/bin/simg2img
	@$(call touch, $@)

# ----------------------------------------------------------------------------
# Target-Install
# ----------------------------------------------------------------------------

$(STATEDIR)/system-core-simg2img.targetinstall:
	@$(call targetinfo)

	@$(call install_init,  system-core-simg2img)
	@$(call install_fixup, system-core-simg2img,PRIORITY,optional)
	@$(call install_fixup, system-core-simg2img,SECTION,base)
	@$(call install_fixup, system-core-simg2img,AUTHOR,"")
	@$(call install_fixup, system-core-simg2img,DESCRIPTION,missing)

	@$(call install_copy,system-core-simg2img , 0, 0, 0755, $(SYSTEM_CORE_SIMG2IMG_DIR)/simg2img , \
		/usr/sbin/simg2img)

	@$(call install_finish, system-core-simg2img)

	@$(call touch, $@)


# ----------------------------------------------------------------------------
# Clean
# ----------------------------------------------------------------------------
system-core-simg2img_clean: $(STATEDIR)/system-core-simg2img.clean

$(STATEDIR)/system-core-simg2img.clean:
	rm -rf $(STATEDIR)/system-core-simg2img.*
	rm -rf $(SYSTEM_CORE_SIMG2IMG_DIR)
