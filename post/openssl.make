#
# -*-makefile-*-
#

#
# OpenSSL 1.0.2x has issues with parallel build on systems with large number
# of CPUs. A sample build error is given below:
#
# --------------------------------------- BEGIN -------------------------------
# ln: failed to create symbolic link 'libcrypto.so': File exists
# make[5]: *** [link_a.gnu] Error 1
# make[4]: *** [do_linux-shared] Error 2
# make[3]: *** [libcrypto.so.1.0.2] Error 2
# make[2]: *** [shared] Error 2
# make[1]: *** [build_crypto] Error 1
# ---------------------------------------- END --------------------------------
#
# Disable parallel build for now.
#

OPENSSL_MAKE_PAR := NO

# vim: syntax=make
