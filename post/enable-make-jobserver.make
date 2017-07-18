#
# -*- makefile -*-
#

#
# PTXDist Toplevel.make explicitly unexports MAKEFLAGS which usually is not a
# problem because the appropriate make flags for internal makes are passed via
# PARALLEMFLAGS=${PARALLEMFLAGS_INTERN}. Some modules unfortunately uses a
# separate build script/tool that internally invokes make and the only way to
# pass any additional options (like jobserver fds) to it is via MAKEFLAGS env
# var. So explicitly export MAKEFLAGS overriding the Toplevel.make directive.
#
export MAKEFLAGS

# vim: syntax=make
