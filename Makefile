BIN := sinty-hostname
DAEMON := sinty-hostnamed
PREFIX ?= /usr
FOUNDATION ?= foundation
OUT ?= build
FOUNDATIONC ?= foundationc

.PHONY: all build test check install clean

all: build

build:
	$(FOUNDATION) build . -o $(OUT)

test:
	$(FOUNDATION) test .

check:
	$(FOUNDATIONC) format --check core && $(FOUNDATIONC) lint core
	$(FOUNDATIONC) format --check sinty-hostname && $(FOUNDATIONC) lint sinty-hostname
	$(FOUNDATIONC) format --check sinty-hostnamed && $(FOUNDATIONC) lint sinty-hostnamed

install: build
	install -Dm755 $(OUT)/$(BIN) $(DESTDIR)$(PREFIX)/bin/$(BIN)
	install -Dm755 $(OUT)/$(DAEMON) $(DESTDIR)$(PREFIX)/libexec/$(DAEMON)
	install -Dm644 packaging/org.freedesktop.hostname1.conf $(DESTDIR)$(PREFIX)/share/dbus-1/system.d/org.freedesktop.hostname1.conf
	install -Dm644 packaging/org.freedesktop.hostname1.service $(DESTDIR)$(PREFIX)/share/dbus-1/system-services/org.freedesktop.hostname1.service
	install -Dm644 packaging/sinty-hostnamed.service $(DESTDIR)$(PREFIX)/lib/systemd/system/sinty-hostnamed.service

clean:
	rm -rf $(OUT)
