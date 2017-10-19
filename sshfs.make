#
# We provide this package
#
PACKAGES-$(PTXCONF_SSHFS) += sshfs

SSHFS_VERSION		:= 2.8
SSHFS_MD5		:= 0ba25e848ee59e2595d6576c8f6284b6
SSHFS			:= sshfs-$(SSHFS_VERSION)
SSHFS_SUFFIX		:= tar.gz
SSHFS_URL		:= https://github.com/libfuse/sshfs/releases/download/sshfs_$(SSHFS_VERSION)/$(SSHFS).$(SSHFS_SUFFIX)
SSHFS_SOURCE		:= $(SRCDIR)/$(SSHFS).$(SSHFS_SUFFIX)
SSHFS_DIR		:= $(BUILDDIR)/$(SSHFS)
SSHFS_LICENSE		:= GPL v2
SSHFS_LICENSE_FILES	:= file://COPYING;md5=b234ee4d69f5fce4486a80fdaf4a4263

# ----------------------------------------------------------------------------
# Target-Install
# ----------------------------------------------------------------------------

$(STATEDIR)/sshfs.targetinstall:
	@$(call targetinfo)

	@$(call install_init, sshfs)
	@$(call install_fixup, sshfs,PRIORITY,optional)
	@$(call install_fixup, sshfs,SECTION,base)
	@$(call install_fixup, sshfs,AUTHOR,missing)
	@$(call install_fixup, sshfs,DESCRIPTION,missing)

	@$(call install_copy, sshfs, 0, 0, 0755, -, /usr/bin/sshfs)

	@$(call install_finish, sshfs)

	@$(call touch)

# vim: syntax=make
