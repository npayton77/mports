PREFIX ?= /usr/local

install:
	@mkdir -p $(PREFIX)/bin
	@cp mports $(PREFIX)/bin/mports
	@chmod +x $(PREFIX)/bin/mports
	@echo "Installed mports to $(PREFIX)/bin/mports"

uninstall:
	@rm -f $(PREFIX)/bin/mports
	@echo "Uninstalled mports"

.PHONY: install uninstall

