#
# See CREDITS for details about who has contributed to this project.
#
# For further information about the PTXdist project and license conditions
# see the README file.
#

#
# We provide this package
#
PACKAGES-$(PTXCONF_STRONGSWAN_FSM) += strongswan-fsm

#
# Paths and names
#
STRONGSWAN_FSM_VERSION	:= 5.3.5
STRONGSWAN_FSM		:= strongswan-fsm-$(STRONGSWAN_FSM_VERSION)
STRONGSWAN_FSM_SRCDIR	:= $(PTXDIST_WORKSPACE)/../opensource/strongswan
STRONGSWAN_FSM_URL	:= lndir://$(STRONGSWAN_FSM_SRCDIR)
STRONGSWAN_FSM_DIR	:= $(BUILDDIR)/$(STRONGSWAN_FSM)

STRONGSWAN_FSM_PATH := PATH=$(CROSS_PATH)
STRONGSWAN_FSM_CONF_ENV := $(CROSS_ENV)
# ----------------------------------------------------------------------------
# Extract
# ----------------------------------------------------------------------------

$(STATEDIR)/strongswan-fsm.extract.post: $(STATEDIR)/autogen-tools
	@$(call targetinfo)
	cd $(STRONGSWAN_FSM_DIR) && \
		$(STRONGSWAN_FSM_PATH) $(STRONGSWAN_FSM_CONF_ENV) sh autogen.sh
	@$(call touch)

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------
STRONGSWAN_FSM_CONF_TOOL := autoconf
STRONGSWAN_FSM_CONF_OPT	:= \
	$(CROSS_AUTOCONF_USR) \
	--$(call ptx/endis, PTXCONF_STRONGSWAN_FSM_GMP)-gmp \
	--$(call ptx/endis, PTXCONF_STRONGSWAN_FSM_VICI)-vici \
	--$(call ptx/endis, PTXCONF_STRONGSWAN_FSM_SWANCTL)-swanctl \
	--$(call ptx/endis, PTXCONF_STRONGSWAN_FSM_AFALG)-af-alg \
	--$(call ptx/endis, PTXCONF_STRONGSWAN_FSM_OPENSSL)-openssl \
	--$(call ptx/endis, PTXCONF_STRONGSWAN_FSM_ENABLE)-fsm \
	--$(call ptx/disen, PTXCONF_STRONGSWAN_FSM_ENABLE)-kernel-netlink \
	--$(call ptx/endis, PTXCONF_STRONGSWAN_FSM_GCM)-gcm \
	--$(call ptx/disen, PTXCONF_STRONGSWAN_FSM_ENABLE)-updown

# ----------------------------------------------------------------------------
# Compile
# ----------------------------------------------------------------------------
STRONGSWAN_FSM_MAKE_PAR := YES
STRONGSWAN_FSM_MAKE_ENV := \
	$(CROSS_ENV) \
	pkg_cppflags="-isystem $(KERNEL_HEADERS_INCLUDE_DIR)/qca $(CROSS_CPPFLAGS)" \
	pkg_cflags="-isystem $(KERNEL_HEADERS_INCLUDE_DIR)/qca $(CROSS_CFLAGS)"

# ----------------------------------------------------------------------------
# Target-Install
# ----------------------------------------------------------------------------

STRONGSWAN_FSM_PLUGINS := \
	aes \
	attr \
	cmac \
	constraints \
	des \
	dnskey \
	fips-prf \
	hmac \
	md5 \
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
	resolve \
	revocation \
	sha1 \
	sha2 \
	socket-default \
	sshkey \
	stroke \
	x509 \
	xauth-generic \
	xcbc

ifeq "$(PTXCONF_STRONGSWAN_FSM_AFALG)" "y"
	STRONGSWAN_FSM_PLUGINS += af-alg
endif

ifeq "$(PTXCONF_STRONGSWAN_FSM_GMP)" "y"
	STRONGSWAN_FSM_PLUGINS += gmp
endif

ifeq "$(PTXCONF_STRONGSWAN_FSM_OPENSSL)" "y"
	STRONGSWAN_FSM_PLUGINS += openssl
endif

ifneq "$(PTXCONF_STRONGSWAN_FSM_ENABLE)" "y"
	STRONGSWAN_FSM_PLUGINS += kernel-netlink
endif

ifeq "$(PTXCONF_STRONGSWAN_FSM_VICI)" "y"
	STRONGSWAN_FSM_PLUGINS += vici
endif

ifneq "$(PTXCONF_STRONGSWAN_FSM_ENABLE)" "y"
	STRONGSWAN_FSM_PLUGINS += updown
endif

$(STATEDIR)/strongswan-fsm.targetinstall:
	@$(call targetinfo)

	@$(call install_init, strongswan-fsm)
	@$(call install_fixup, strongswan-fsm,PRIORITY,optional)
	@$(call install_fixup, strongswan-fsm,SECTION,base)
	@$(call install_fixup, strongswan-fsm,AUTHOR,missing)
	@$(call install_fixup, strongswan-fsm,DESCRIPTION,missing)

	@touch $(PTXDIST_WORKSPACE)/projectroot/etc/ipsec.secrets
	@$(call install_alternative, strongswan-fsm, 0, 0, 0644, /etc/strongswan.conf)
	@$(call install_alternative, strongswan-fsm, 0, 0, 0640, /etc/ipsec.conf)
	@$(call install_alternative, strongswan-fsm, 0, 0, 0640, /etc/ipsec.secrets)

	@$(call install_tree, strongswan-fsm, 0, 0, -, /etc/strongswan.d)
	@$(call install_tree, strongswan-fsm, 0, 0, -, /usr/libexec/ipsec)
	@$(call install_tree, strongswan-fsm, 0, 0, -, /usr/sbin)
	@$(call install_tree, strongswan-fsm, 0, 0, -, /usr/bin)

ifeq "$(PTXCONF_STRONGSWAN_FSM_SWANCTL)" "y"
	@$(call install_alternative, strongswan-fsm, 0, 0, 0640, /etc/swanctl/swanctl.conf)
	@$(call install_copy, strongswan-fsm, 0, 0, 0755, /etc/swanctl/x509)
	@$(call install_copy, strongswan-fsm, 0, 0, 0755, /etc/swanctl/x509ca)
	@$(call install_copy, strongswan-fsm, 0, 0, 0755, /etc/swanctl/x509aa)
	@$(call install_copy, strongswan-fsm, 0, 0, 0755, /etc/swanctl/x509crl)
	@$(call install_copy, strongswan-fsm, 0, 0, 0755, /etc/swanctl/x509ac)
	@$(call install_copy, strongswan-fsm, 0, 0, 0750, /etc/swanctl/rsa)
	@$(call install_copy, strongswan-fsm, 0, 0, 0750, /etc/swanctl/ecdsa)
	@$(call install_copy, strongswan-fsm, 0, 0, 0750, /etc/swanctl/pkcs8)
	@$(call install_copy, strongswan-fsm, 0, 0, 0750, /etc/swanctl/pkcs12)
endif

	@$(call install_copy, strongswan-fsm, 0, 0, 0755, /etc/ipsec.d)
	@$(call install_copy, strongswan-fsm, 0, 0, 0755, /etc/ipsec.d/cacerts)
	@$(call install_copy, strongswan-fsm, 0, 0, 0755, /etc/ipsec.d/ocspcerts)
	@$(call install_copy, strongswan-fsm, 0, 0, 0755, /etc/ipsec.d/certs)
	@$(call install_copy, strongswan-fsm, 0, 0, 0755, /etc/ipsec.d/acerts)
	@$(call install_copy, strongswan-fsm, 0, 0, 0755, /etc/ipsec.d/aacerts)
	@$(call install_copy, strongswan-fsm, 0, 0, 0755, /etc/ipsec.d/crls)
	@$(call install_copy, strongswan-fsm, 0, 0, 0755, /etc/ipsec.d/reqs)
	@$(call install_copy, strongswan-fsm, 0, 0, 0750, /etc/ipsec.d/private)

	@$(call install_lib, strongswan-fsm, 0, 0, 644, ipsec/libstrongswan)
	@$(call install_lib, strongswan-fsm, 0, 0, 644, ipsec/libhydra)
	@$(call install_lib, strongswan-fsm, 0, 0, 644, ipsec/libcharon)

ifeq "$(PTXCONF_STRONGSWAN_FSM_VICI)" "y"
	@$(call install_lib, strongswan-fsm, 0, 0, 644, ipsec/libvici)
endif

	@$(foreach plugin, $(STRONGSWAN_FSM_PLUGINS), \
		$(call install_copy, strongswan-fsm, 0, 0, 644, -, \
			/usr/lib/ipsec/plugins/libstrongswan-$(plugin).so);)

	@$(call install_copy, strongswan-fsm, 0, 0, 755, -, /usr/bin/pki)

	@$(call install_finish, strongswan-fsm)

	@$(call touch)

# vim: syntax=make
