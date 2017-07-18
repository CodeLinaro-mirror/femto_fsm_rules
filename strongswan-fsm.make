PACKAGES-$(PTXCONF_STRONGSWAN_FSM) += strongswan-fsm
QTI_PACKAGES-$(PTXCONF_STRONGSWAN_FSM) += strongswan-fsm

STRONGSWAN_FSM_VERSION := 5.3.5
STRONGSWAN_FSM_SRCDIR  := $(PTXDIST_WORKSPACE)/opensource/strongswan
STRONGSWAN_FSM_URL     := lndir://$(STRONGSWAN_FSM_SRCDIR)

# ----------------------------------------------------------------------------
# Extract
# ----------------------------------------------------------------------------
STRONGSWAN_FSM_CONF_ENV = $(CROSS_ENV)

# Override the extract.post target to run autogen.sh
$(STATEDIR)/strongswan-fsm.extract.post: $(STATEDIR)/autogen-tools
	@$(call targetinfo)
	cd $(STRONGSWAN_FSM_DIR) && \
		$(STRONGSWAN_FSM_PATH) $(STRONGSWAN_FSM_CONF_ENV) sh autogen.sh
	@$(call touch)

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------
STRONGSWAN_FSM_CONF_TOOL := autoconf
STRONGSWAN_FSM_CONF_OPT = \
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
STRONGSWAN_FSM_EXTRA_ENV += \
	pkg_cppflags="-isystem $(KERNEL_HEADERS_INCLUDE_DIR)/qca $(CROSS_CPPFLAGS)" \
	pkg_cflags="-isystem $(KERNEL_HEADERS_INCLUDE_DIR)/qca $(CROSS_CFLAGS)"

STRONGSWAN_FSM_MAKE_OPT = -f $(STRONGSWAN_FSM_DIR)/Makefile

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

STRONGSWAN_FSM_AUTHOR := missing
STRONGSWAN_FSM_PATHS := /etc /usr/libexec/ipsec /usr/sbin /usr/bin
STRONGSWAN_FSM_LIBS := ipsec/libstrongswan ipsec/libhydra ipsec/libcharon
STRONGSWAN_FSM_LIBS += \
	$(foreach plugin, $(STRONGSWAN_FSM_PLUGINS), \
		ipsec/plugins/libstrongswan-$(plugin) )
STRONGSWAN_FSM_LIBPATH := /usr

ifeq "$(PTXCONF_STRONGSWAN_FSM_VICI)" "y"
STRONGSWAN_FSM_LIBS += ipsec/libvici
endif

# This is creating default empty files and dirs, plus installing alternative
# files to the defaults, where applicable.
define STRONGSWAN_FSM_TGT_INSTALL
	touch $(PTXDIST_WORKSPACE)/projectroot/etc/ipsec.secrets
	$(call install_alternative, strongswan-fsm, 0, 0, 0644, \
		/etc/strongswan.conf)
	$(call install_alternative, strongswan-fsm, 0, 0, 0640, \
		/etc/ipsec.conf)
	$(call install_alternative, strongswan-fsm, 0, 0, 0640, \
		/etc/ipsec.secrets)
	$(call install_copy, strongswan-fsm, 0, 0, 0755, /etc/ipsec.d)
	$(call install_copy, strongswan-fsm, 0, 0, 0755, /etc/ipsec.d/cacerts)
	$(call install_copy, strongswan-fsm, 0, 0, 0755, \
		/etc/ipsec.d/ocspcerts)
	$(call install_copy, strongswan-fsm, 0, 0, 0755, /etc/ipsec.d/certs)
	$(call install_copy, strongswan-fsm, 0, 0, 0755, /etc/ipsec.d/acerts)
	$(call install_copy, strongswan-fsm, 0, 0, 0755, /etc/ipsec.d/aacerts)
	$(call install_copy, strongswan-fsm, 0, 0, 0755, /etc/ipsec.d/crls)
	$(call install_copy, strongswan-fsm, 0, 0, 0755, /etc/ipsec.d/reqs)
	$(call install_copy, strongswan-fsm, 0, 0, 0750, /etc/ipsec.d/private)

endef

ifeq "$(PTXCONF_STRONGSWAN_FSM_SWANCTL)" "y"
STRONGSWAN_FSM_TGT_INSTALL += \
	$(call install_alternative, strongswan-fsm, 0, 0, 0640, \
		/etc/swanctl/swanctl.conf); \
	$(call install_copy, strongswan-fsm, 0, 0, 0755, /etc/swanctl/x509); \
	$(call install_copy, strongswan-fsm, 0, 0, 0755, /etc/swanctl/x509ca); \
	$(call install_copy, strongswan-fsm, 0, 0, 0755, /etc/swanctl/x509aa); \
	$(call install_copy, strongswan-fsm, 0, 0, 0755, /etc/swanctl/x509crl); \
	$(call install_copy, strongswan-fsm, 0, 0, 0755, /etc/swanctl/x509ac); \
	$(call install_copy, strongswan-fsm, 0, 0, 0750, /etc/swanctl/rsa); \
	$(call install_copy, strongswan-fsm, 0, 0, 0750, /etc/swanctl/ecdsa); \
	$(call install_copy, strongswan-fsm, 0, 0, 0750, /etc/swanctl/pkcs8); \
	$(call install_copy, strongswan-fsm, 0, 0, 0750, /etc/swanctl/pkcs12)

endif

# vim: syntax=make
