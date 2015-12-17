#
# See CREDITS for details about who has contributed to this project.
#
# For further information about the PTXdist project and license conditions
# see the README file.
#

#
# We provide this package
#
PACKAGES-$(PTXCONF_STRONGSWAN) += strongswan

#
# Paths and names
#
STRONGSWAN_VERSION	:= 5.3.5
STRONGSWAN		:= strongswan
STRONGSWAN_SRCDIR	:= $(PTXDIST_WORKSPACE)/../opensource/$(STRONGSWAN)
STRONGSWAN_URL		:= lndir://$(STRONGSWAN_SRCDIR)
STRONGSWAN_DIR		:= $(BUILDDIR)/$(STRONGSWAN)-$(STRONGSWAN_VERSION)

# ----------------------------------------------------------------------------
# Extract
# ----------------------------------------------------------------------------

$(STATEDIR)/strongswan.extract.post: $(STATEDIR)/autogen-tools
	@$(call targetinfo)
	cd $(STRONGSWAN_DIR) && $(CROSS_ENV) PATH=$(CROSS_PATH) sh autogen.sh
	@$(call touch)

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------
STRONGSWAN_CONF_TOOL	:= autoconf
STRONGSWAN_CONF_OPT	:= \
	$(CROSS_AUTOCONF_USR) \
	--with-gnu-ld \
	--disable-static \
	--with-linux-headers=$(PTXCONF_SYSROOT_TARGET)/usr/include \
	--disable-gmp \
	--enable-openssl \
	--enable-vici \
	--enable-swanctl \
	--enable-af-alg

# ----------------------------------------------------------------------------
# Target-Install
# ----------------------------------------------------------------------------

STRONGSWAN_PLUGINS := \
	cmac \
	constraints \
	dnskey \
	fips-prf \
	hmac \
	nonce \
	pem \
	pgp \
	pkcs1 \
	pkcs7 \
	pkcs8 \
	pkcs12 \
	pubkey \
	random \
	rc2 \
	revocation \
	sshkey \
	x509 \
	xcbc \
	attr \
	resolve \
	socket-default \
	kernel-netlink \
	vici \
	openssl \
	af-alg

$(STATEDIR)/strongswan.targetinstall:
	@$(call targetinfo)

	@$(call install_init, strongswan)
	@$(call install_fixup, strongswan,PRIORITY,optional)
	@$(call install_fixup, strongswan,SECTION,base)
	@$(call install_fixup, strongswan,AUTHOR,missing)
	@$(call install_fixup, strongswan,DESCRIPTION,missing)

	@$(call install_alternative, strongswan, 0, 0, 0644, /etc/strongswan.conf)
	@$(call install_alternative, strongswan, 0, 0, 0640, /etc/ipsec.conf)
	@$(call install_alternative, strongswan, 0, 0, 0640, /etc/swanctl/swanctl.conf)

	@$(call install_tree, strongswan, 0, 0, -, /etc/strongswan.d)
	@$(call install_tree, strongswan, 0, 0, -, /usr/libexec/ipsec)
	@$(call install_tree, strongswan, 0, 0, -, /usr/sbin)
	@$(call install_tree, strongswan, 0, 0, -, /usr/bin)

	@$(call install_copy, strongswan, 0, 0, 0755, /etc/swanctl/x509)
	@$(call install_copy, strongswan, 0, 0, 0755, /etc/swanctl/x509ca)
	@$(call install_copy, strongswan, 0, 0, 0755, /etc/swanctl/x509aa)
	@$(call install_copy, strongswan, 0, 0, 0755, /etc/swanctl/x509crl)
	@$(call install_copy, strongswan, 0, 0, 0755, /etc/swanctl/x509ac)
	@$(call install_copy, strongswan, 0, 0, 0750, /etc/swanctl/rsa)
	@$(call install_copy, strongswan, 0, 0, 0750, /etc/swanctl/ecdsa)
	@$(call install_copy, strongswan, 0, 0, 0750, /etc/swanctl/pkcs8)
	@$(call install_copy, strongswan, 0, 0, 0750, /etc/swanctl/pkcs12)

	@$(call install_copy, strongswan, 0, 0, 0755, /etc/ipsec.d)
	@$(call install_copy, strongswan, 0, 0, 0755, /etc/ipsec.d/cacerts)
	@$(call install_copy, strongswan, 0, 0, 0755, /etc/ipsec.d/ocspcerts)
	@$(call install_copy, strongswan, 0, 0, 0755, /etc/ipsec.d/certs)
	@$(call install_copy, strongswan, 0, 0, 0755, /etc/ipsec.d/acerts)
	@$(call install_copy, strongswan, 0, 0, 0755, /etc/ipsec.d/aacerts)
	@$(call install_copy, strongswan, 0, 0, 0755, /etc/ipsec.d/crls)
	@$(call install_copy, strongswan, 0, 0, 0755, /etc/ipsec.d/reqs)
	@$(call install_copy, strongswan, 0, 0, 0750, /etc/ipsec.d/private)

	@$(call install_lib, strongswan, 0, 0, 644, ipsec/libstrongswan)
	@$(call install_lib, strongswan, 0, 0, 644, ipsec/libhydra)
	@$(call install_lib, strongswan, 0, 0, 644, ipsec/libcharon)
	@$(call install_lib, strongswan, 0, 0, 644, ipsec/libvici)

	@$(foreach plugin, $(STRONGSWAN_PLUGINS), \
		$(call install_copy, strongswan, 0, 0, 644, -, \
			/usr/lib/ipsec/plugins/libstrongswan-$(plugin).so);)

	@$(call install_copy, strongswan, 0, 0, 755, -, /usr/bin/pki)

	@$(call install_finish, strongswan)

	@$(call touch)

# vim: syntax=make
