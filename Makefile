BIN := sinty-hostname
DAEMON := sinty-hostnamed
PREFIX ?= /usr
FOUNDATION ?= foundation
FOUNDATIONC ?= foundationc

.PHONY: all build test check install clean

all: build

build:
	$(FOUNDATION) build cli -o $(BIN)
	$(FOUNDATION) build . -o $(DAEMON)

test:
	cd core && $(FOUNDATION) test .

check:
	$(FOUNDATIONC) format --check . && $(FOUNDATIONC) lint .
	cd core && $(FOUNDATIONC) format --check . && $(FOUNDATIONC) lint .
	cd cli && $(FOUNDATIONC) format --check . && $(FOUNDATIONC) lint .

install: build
	install -Dm755 $(BIN) $(DESTDIR)$(PREFIX)/bin/$(BIN)
	install -Dm755 $(DAEMON) $(DESTDIR)$(PREFIX)/libexec/$(DAEMON)
	install -Dm644 packaging/org.freedesktop.hostname1.conf $(DESTDIR)$(PREFIX)/share/dbus-1/system.d/org.freedesktop.hostname1.conf
	install -Dm644 packaging/org.freedesktop.hostname1.service $(DESTDIR)$(PREFIX)/share/dbus-1/system-services/org.freedesktop.hostname1.service
	install -Dm644 packaging/sinty-hostnamed.service $(DESTDIR)$(PREFIX)/lib/systemd/system/sinty-hostnamed.service

clean:
	rm -f $(BIN) $(DAEMON)
