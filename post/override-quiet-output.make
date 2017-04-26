#!/usr/bin/make
#
# -*-makefile-*-
#
# Override targetinfo and touch macros' silent mode output to avoid using
# terminal colors and prefix each line with platform sub-type information
#


PLATFORM_SUBTYPE_SPACED := $(shell printf '%-25s' '$(PTXCONF_PLATFORM)')

#
# targetinfo
#
# Print out the targetinfo line on the terminal
#
ifdef PTXDIST_QUIET
ifdef PTXDIST_FD_STDOUT
_targetinfo_opt_output := echo "[$(PLATFORM_SUBTYPE_SPACED)] started : $${target}" >&$(PTXDIST_FD_STDOUT);
endif
endif

#
# touch
#
ifdef PTXDIST_QUIET
ifdef PTXDIST_FD_STDOUT
_touch_opt_output := echo "[$(PLATFORM_SUBTYPE_SPACED)] finished: $${target}" >&$(PTXDIST_FD_STDOUT);
endif
endif

# vim: syntax=make

