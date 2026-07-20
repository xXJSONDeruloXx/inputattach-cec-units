PREFIX := /usr
DATADIRROOT := $(PREFIX)/share
DOCDIR := $(DATADIRROOT)/doc
LICENSEDIR := $(DATADIRROOT)/licenses
PKG_CONFIG := pkg-config
UDEV_DIR := $(shell $(PKG_CONFIG) udev --variable=udev_dir)
UDEV_RULES_DIR := $(UDEV_DIR)/rules.d
SYSTEMD_SYSTEM_UNIT_DIR := $(shell $(PKG_CONFIG) systemd --variable=systemd_system_unit_dir)
LIBEXECDIR := $(PREFIX)/libexec

SERVICES := pulse8-cec-inputattach@.service rainshadow-cec-inputattach@.service
HELPERS := pulse8-cec-inputattach-wait

all: install

install:
	install -d -m 755 "$(DESTDIR)$(DOCDIR)/inputattach-cec-units"
	install -d -m 755 "$(DESTDIR)$(LICENSEDIR)/inputattach-cec-units"
	install -d -m 755 "$(DESTDIR)$(UDEV_RULES_DIR)"
	install -d -m 755 "$(DESTDIR)$(SYSTEMD_SYSTEM_UNIT_DIR)"
	install -d -m 755 "$(DESTDIR)$(LIBEXECDIR)"
	install -m 644 README.md "$(DESTDIR)$(DOCDIR)/inputattach-cec-units"
	install -m 644 LICENSE "$(DESTDIR)$(LICENSEDIR)/inputattach-cec-units"
	install -m 644 60-inputattach-cec.rules "$(DESTDIR)$(UDEV_RULES_DIR)"
	install -m 644 $(SERVICES) "$(DESTDIR)$(SYSTEMD_SYSTEM_UNIT_DIR)"
	install -m 755 $(HELPERS) "$(DESTDIR)$(LIBEXECDIR)"

reload:
	systemctl daemon-reload
	udevadm control -R

.PHONY: install
