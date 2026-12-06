# Reading PDFs and editable sources for china.
.DEFAULT_GOAL := open
PREFIX ?= $(HOME)/.global
ROOT_OPEN ?= xdg-open
PYTHON ?= python3

BOOKS := analects art-of-war book-of-documents book-of-rites classic-of-poetry doctrine-of-the-mean dream-of-the-red-chamber great-learning i-ching mencius spring-and-autumn-annals
PDFS := $(BOOKS:%=build/%.pdf)
REBUILDS := $(BOOKS:%=rebuild-%)
DEST := $(DESTDIR)$(PREFIX)/share/doc/old-books/china

.PHONY: help open open-pdf pdf build rebuild install develop uninstall clean check $(BOOKS) $(REBUILDS)
help:
	@printf '%s\n' 'Books: $(BOOKS)' \
	    'make BOOK opens its PDF; make rebuild-BOOK typesets the editable sources.' \
	    'make build | check | install | develop | uninstall | clean'

open open-pdf: analects
pdf: build/analects.pdf
build: $(PDFS)
rebuild: $(REBUILDS)

$(BOOKS): %: build/%.pdf
	@"$(ROOT_OPEN)" "$<"

build/%.pdf: editions/%.pdf
	@install -D -m 644 -- "$<" "$@"

$(REBUILDS): rebuild-%:
	@$(PYTHON) -c 'import pypdf' || { printf '%s\n' 'Install pypdf for source rebuilds (see bin/requirements.txt).' >&2; exit 1; }
	$(PYTHON) -B bin/logos.py pdf "$*"
	@install -D -m 644 -- "china-$*/master.pdf" "build/$*.pdf"

check:
	$(PYTHON) -B bin/logos.py validate all

install: build
	@install -d -- "$(DEST)"
	@install -m 644 -- $(PDFS) "$(DEST)"

develop: build
	@install -d -- "$(DEST)"
	@for pdf in $(PDFS); do \
	    ln -sfnT -- "$(CURDIR)/$$pdf" "$(DEST)/$${pdf##*/}" || exit; \
	done

uninstall:
	@rm -f -- $(BOOKS:%="$(DEST)/%.pdf")

clean:
	@rm -f -- $(PDFS) china-*/master.pdf china-*/cover.pdf china-*/pdf/*-volume-*.pdf
	@$(PYTHON) -B bin/logos.py clean all
