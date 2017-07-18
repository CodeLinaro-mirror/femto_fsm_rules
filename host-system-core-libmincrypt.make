# We provide this package
HOST_PACKAGES-$(PTXCONF_HOST_SYSTEM_CORE_LIBMINCRYPT) += host-system-core-libmincrypt

# Paths and names
HOST_SYSTEM_CORE_LIBMINCRYPT_VERSION := 1.0
HOST_SYSTEM_CORE_LIBMINCRYPT         := \
	system/core/libmincrypt-$(HOST_SYSTEM_CORE_LIBMINCRYPT_VERSION)
# path to directory containing source files
HOST_SYSTEM_CORE_LIBMINCRYPT_SRCDIR  := \
	$(PTXDIST_WORKSPACE)/opensource/system/core/libmincrypt
HOST_SYSTEM_CORE_LIBMINCRYPT_URL     := \
	file://$(HOST_SYSTEM_CORE_LIBMINCRYPT_SRCDIR)
HOST_SYSTEM_CORE_LIBMINCRYPT_DIR     := \
	$(HOST_BUILDDIR)/$(HOST_SYSTEM_CORE_LIBMINCRYPT)

# ----------------------------------------------------------------------------
# Extract
# ----------------------------------------------------------------------------
$(STATEDIR)/host-system-core-libmincrypt.extract:
	@$(call targetinfo)
	mkdir -p $(HOST_SYSTEM_CORE_LIBMINCRYPT_DIR)
	@$(call touch)

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------
LIBMINCRYPT_SRC := rsa.c sha.c sha256.c
LIBMINCRYPT_CFLAGS := \
	$(patsubst -Wno-unused-but-set-variable,,\
		$(patsubst -Werror,,$(QCT_CFLAGS))) \
	-I$(HOST_SYSTEM_CORE_LIBMINCRYPT_SRCDIR)/../include
LIBMINCRYPT_MK := $(HOST_SYSTEM_CORE_LIBMINCRYPT_DIR)/Makefile

$(STATEDIR)/host-system-core-libmincrypt.prepare:
	@$(call targetinfo)
	@echo 'CFLAGS += $(LIBMINCRYPT_CFLAGS)' > $(LIBMINCRYPT_MK)
	@echo '' >> $(LIBMINCRYPT_MK)
	@echo 'vpath %.c $(HOST_SYSTEM_CORE_LIBMINCRYPT_SRCDIR)' >> $(LIBMINCRYPT_MK)
	@echo '' >> $(LIBMINCRYPT_MK)
	@echo 'libmincrypt_src_files := $(LIBMINCRYPT_SRC)' >> $(LIBMINCRYPT_MK)
	@echo 'libmincrypt_src_obj := $$(libmincrypt_src_files:.c=.o)' >> $(LIBMINCRYPT_MK)
	@echo '' >> $(LIBMINCRYPT_MK)
	@echo 'all: libmincrypt.a' >> $(LIBMINCRYPT_MK)
	@echo '' >> $(LIBMINCRYPT_MK)
	@echo 'libmincrypt.a: $$(libmincrypt_src_obj)' >> $(LIBMINCRYPT_MK)
	@echo '	$$(AR) crsP $$@ $$^' >> $(LIBMINCRYPT_MK)
	@$(call touch)

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------
HOST_SYSTEM_CORE_LIBMINCRYPT_PATH = PATH=$(HOST_PATH)
HOST_SYSTEM_CORE_LIBMINCRYPT_MAKE_ENV = $(HOST_ENV)

# ----------------------------------------------------------------------------
# Install
# ----------------------------------------------------------------------------
$(STATEDIR)/host-system-core-libmincrypt.install:
	@$(call targetinfo)
	@install -v -d -m0755 $(HOST_SYSTEM_CORE_LIBMINCRYPT_PKGDIR)/lib
	@install -v -m0644 $(HOST_SYSTEM_CORE_LIBMINCRYPT_DIR)/libmincrypt.a \
		$(HOST_SYSTEM_CORE_LIBMINCRYPT_PKGDIR)/lib/
	@$(call touch)

# vim: syntax=make
