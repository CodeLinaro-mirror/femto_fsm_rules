# -*-makefile-*-

#
# For aarch64 builds, the libffi build is retrieving the lib directory as
# 'lib64' instead of 'lib'. PTXDist is setting the lib directory as 'lib' for
# the same compiler, which causes errors in targetinstall:
#
#         Error: ptxd_lib_install: cannot find library 'libffi'!
#
# This is a workaround to copy the libs from 'lib64' to 'lib' in the
# libffi PKGDIR to satisfy the install_lib command during targetinstall stage.
#
$(STATEDIR)/libffi.lib64fix: $(STATEDIR)/libffi.install
	@$(call targetinfo)
	@if [ -e $(LIBFFI_PKGDIR)/usr/lib64 ]; then \
		cp -vaf $(LIBFFI_PKGDIR)/usr/lib64/* $(LIBFFI_PKGDIR)/usr/lib/;\
	fi
	@$(call touch)

$(STATEDIR)/libffi.install.pack $(STATEDIR)/libffi.install.post: $(STATEDIR)/libffi.lib64fix

# vim: syntax=make
