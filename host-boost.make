# -*-makefile-*-
#
# Copyright (C) 2006 by Robert Schwebel
#               2009 by Marc Kleine-Budde <mkl@pengutronix.de>
#
# See CREDITS for details about who has contributed to this project.
#
# For further information about the PTXdist project and license conditions
# see the README file.
#

#
# We provide this package
#
HOST_PACKAGES-$(PTXCONF_HOST_BOOST) += host-boost

# ----------------------------------------------------------------------------
# Prepare
# ----------------------------------------------------------------------------

ifneq ($(PTXCONF_HOST_BOOST_INST_NOMT_DBG)$(PTXCONF_HOST_BOOST_INST_MT_DBG),)
HOST_JAM_LIB_DEBUG    := debug
endif
ifneq ($(PTXCONF_HOST_BOOST_INST_NOMT_RED)$(PTXCONF_HOST_BOOST_INST_MT_RED),)
HOST_JAM_LIB_RELEASE  := release
endif
ifneq ($(PTXCONF_HOST_BOOST_INST_NOMT_DBG)$(PTXCONF_HOST_BOOST_INST_NOMT_RED),)
HOST_JAM_LIB_SINGLE   := single
endif
ifneq ($(PTXCONF_HOST_BOOST_INST_MT_DBG)$(PTXCONF_HOST_BOOST_INST_MT_RED),)
HOST_JAM_LIB_MULTI    := multi
endif

# they reinvent their own wheel make: jam
# -q: quit on error
# -d: debug level, default=1
HOST_BOOST_JAM   := \
	$(HOST_BOOST_DIR)/b2 \
	--user-config=user-config.jam \
	-q \
	--layout=tagged \
	-sNO_BZIP2=0 \
	-sZLIB_INCLUDE=$(SYSROOT)/usr/include \
	-sZLIB_LIBPATH=$(SYSROOT)/usr/lib \
	variant=$(subst $(space),$(comma),$(strip $(HOST_JAM_LIB_DEBUG) $(HOST_JAM_LIB_RELEASE))) \
	threading=$(subst $(space),$(comma),$(strip $(HOST_JAM_LIB_SINGLE) $(HOST_JAM_LIB_MULTI))) \
	link=static \
	toolset=gcc \
	target-os=linux

HOST_JAM_PAR := \
	$(filter -j%,$(if $(PTXDIST_PARALLELMFLAGS),\
		$(PTXDIST_PARALLELMFLAGS),$(PARALLELMFLAGS)))
HOST_JAM_MAKE_OPT := \
	$(if $(shell test $(subst -j,,$(HOST_JAM_PAR)) -le 64 && echo 1),\
		$(HOST_JAM_PAR),-j64) stage

HOST_JAM_INSTALL_OPT  := \
	install

# boost doesn't provide "no library" choice. If the library list is empty, it
# goes for all libraries. We start at least with date_time lib here to avoid
# this
HOST_BOOST_LIBRARIES-y                                     := date_time

HOST_BOOST_LIBRARIES-$(PTXCONF_HOST_BOOST_ATOMIC)          += atomic
HOST_BOOST_LIBRARIES-$(PTXCONF_HOST_BOOST_CHRONO)          += chrono
HOST_BOOST_LIBRARIES-$(PTXCONF_HOST_BOOST_CONTEXT)         += context
HOST_BOOST_LIBRARIES-$(PTXCONF_HOST_BOOST_COROUTINE)       += coroutine
HOST_BOOST_LIBRARIES-$(PTXCONF_HOST_BOOST_DATE_TIME)       += date_time
HOST_BOOST_LIBRARIES-$(PTXCONF_HOST_BOOST_EXCEPTION)       += exception
HOST_BOOST_LIBRARIES-$(PTXCONF_HOST_BOOST_FILESYSTEM)      += filesystem
HOST_BOOST_LIBRARIES-$(PTXCONF_HOST_BOOST_GRAPH)           += graph
HOST_BOOST_LIBRARIES-$(PTXCONF_HOST_BOOST_GRAPH_PARALLEL)  += graph_parallel
HOST_BOOST_LIBRARIES-$(PTXCONF_HOST_BOOST_IOSTREAMS)       += iostreams
HOST_BOOST_LIBRARIES-$(PTXCONF_HOST_BOOST_LOCALE)          += locale
HOST_BOOST_LIBRARIES-$(PTXCONF_HOST_BOOST_LOG)             += log
HOST_BOOST_LIBRARIES-$(PTXCONF_HOST_BOOST_MATH)            += math
HOST_BOOST_LIBRARIES-$(PTXCONF_HOST_BOOST_MPI)             += mpi
HOST_BOOST_LIBRARIES-$(PTXCONF_HOST_BOOST_PROGRAM_OPTIONS) += program_options
HOST_BOOST_LIBRARIES-$(PTXCONF_HOST_BOOST_PYTHON)          += python
HOST_BOOST_LIBRARIES-$(PTXCONF_HOST_BOOST_RANDOM)          += random
HOST_BOOST_LIBRARIES-$(PTXCONF_HOST_BOOST_REGEX)           += regex
HOST_BOOST_LIBRARIES-$(PTXCONF_HOST_BOOST_SERIALIZATION)   += serialization
HOST_BOOST_LIBRARIES-$(PTXCONF_HOST_BOOST_SIGNALS)         += signals
HOST_BOOST_LIBRARIES-$(PTXCONF_HOST_BOOST_SYSTEM)          += system
HOST_BOOST_LIBRARIES-$(PTXCONF_HOST_BOOST_TEST)            += test
HOST_BOOST_LIBRARIES-$(PTXCONF_HOST_BOOST_THREAD)          += thread
HOST_BOOST_LIBRARIES-$(PTXCONF_HOST_BOOST_TIMER)           += timer
HOST_BOOST_LIBRARIES-$(PTXCONF_HOST_BOOST_WAVE)            += wave

HOST_BOOST_CONF_TOOL := NO
HOST_BOOST_CONF_OPT  := \
	--with-toolset=gcc \
	--prefix="$(PTXCONF_SYSROOT_HOST)/usr" \
	--with-libraries="$(subst $(space),$(comma),$(HOST_BOOST_LIBRARIES-y))" \
	--without-icu

$(STATEDIR)/host-boost.prepare:
	@$(call targetinfo)
	cd $(HOST_BOOST_DIR) && ./bootstrap.sh $(HOST_BOOST_CONF_OPT)
	@cd $(HOST_BOOST_DIR) && \
	  echo "using gcc : x86 : g++ ;"                > $(HOST_BOOST_DIR)/user-config.jam
	@echo "all:"                                    > $(HOST_BOOST_DIR)/Makefile
	@echo "	@$(HOST_BOOST_JAM) $(HOST_JAM_MAKE_OPT)"    >> $(HOST_BOOST_DIR)/Makefile
	@echo "install:"                               >> $(HOST_BOOST_DIR)/Makefile
	@echo "	@$(HOST_BOOST_JAM) $(HOST_JAM_INSTALL_OPT)" >> $(HOST_BOOST_DIR)/Makefile
	@$(call touch)

# vim: syntax=make
