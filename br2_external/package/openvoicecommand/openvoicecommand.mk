################################################################################
#
#  OpenVoiceCommand: spoken commands for the X6100 GUI
#
################################################################################

OPENVOICECOMMAND_VERSION = v0.2.0
# Private until it is released: Buildroot's git needs GitHub access to
# fetch it (or OPENVOICECOMMAND_OVERRIDE_SRCDIR in local.mk). When it is
# made public it becomes OpenX6100/OpenVoiceCommand.
OPENVOICECOMMAND_SITE = https://github.com/OpenX6100/OpenVoiceCommand_dev
OPENVOICECOMMAND_SITE_METHOD = git
OPENVOICECOMMAND_LICENSE = GPL-3.0+ (ovcd), Apache-2.0 (Vosk and its model), \
	LGPL-2.1+ (glibc), GPL-3.0 with GCC Runtime Library Exception (GCC runtime)
OPENVOICECOMMAND_LICENSE_FILES = COPYING runtime/licenses/Apache-2.0 \
	runtime/licenses/glibc.copyright runtime/licenses/gcc-runtime.copyright

# ovcd and its libraries come prebuilt for glibc (tools/build.sh in the
# OpenVoiceCommand repository): Vosk needs glibc and the image's C library
# is not glibc, so nothing is compiled here. The GUI starts bin/ovcd
# through lib/ld-linux-armhf.so.3 --library-path lib.
OPENVOICECOMMAND_DIR_DST = $(TARGET_DIR)/usr/share/openvoicecommand

define OPENVOICECOMMAND_INSTALL_TARGET_CMDS
	rm -rf $(OPENVOICECOMMAND_DIR_DST)
	mkdir -p $(OPENVOICECOMMAND_DIR_DST)/bin $(OPENVOICECOMMAND_DIR_DST)/lib
	$(INSTALL) -m 0755 $(@D)/runtime/bin/ovcd $(OPENVOICECOMMAND_DIR_DST)/bin/
	$(INSTALL) -m 0755 $(@D)/runtime/lib/ld-linux-armhf.so.3 $(OPENVOICECOMMAND_DIR_DST)/lib/
	$(INSTALL) -m 0644 $(@D)/runtime/lib/libc.so.6 $(@D)/runtime/lib/libm.so.6 \
		$(@D)/runtime/lib/libdl.so.2 $(@D)/runtime/lib/libpthread.so.0 \
		$(@D)/runtime/lib/libstdc++.so.6 $(@D)/runtime/lib/libgcc_s.so.1 \
		$(@D)/runtime/lib/libatomic.so.1 $(@D)/runtime/lib/libvosk.so \
		$(OPENVOICECOMMAND_DIR_DST)/lib/
	cp -r $(@D)/runtime/model $(@D)/runtime/licenses $(OPENVOICECOMMAND_DIR_DST)/
	$(INSTALL) -m 0644 $(@D)/COPYING $(@D)/README.md $(OPENVOICECOMMAND_DIR_DST)/
	$(INSTALL) -m 0644 $(@D)/runtime/README.md $(OPENVOICECOMMAND_DIR_DST)/README_runtime.md
endef

$(eval $(generic-package))
