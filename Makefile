OSER_URL := https://github.com/sampsn/oser.git

.PHONY: setup sync

setup:
	@if [ ! -e oser ]; then \
		git clone --depth=1 --filter=blob:none --sparse "$(OSER_URL)" oser && \
		git -C oser sparse-checkout set curriculum knowledge; \
	fi
	@test -d oser/.git && test -f oser/curriculum/README.md && test -d oser/knowledge || \
		{ echo "Check the existing oser/ checkout. See README.md."; exit 1; }
	@echo "Ready. Run ./study"

sync:
	@test -d oser/.git || { echo "Run make setup first."; exit 1; }
	git -C oser pull --ff-only
