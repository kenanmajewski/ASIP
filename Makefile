VIEWER ?= $(shell command -v xdg-open >/dev/null 2>&1 && echo xdg-open || echo open)
ARCHIVE := LaTeX_Project_Archive.zip
SOURCES := $(wildcard sessions/*/*.tex exercises/*.tex exercises/*/*.tex projects/*/*.tex)
PDFS := $(SOURCES:.tex=.pdf)
EXTS := aux bbl bcf blg fdb_latexmk fls lof log lot nav out run.xml snm synctex.gz toc
PDFLATEX := pdflatex -interaction=nonstopmode -halt-on-error -file-line-error

.PHONY: all help build view zip clean deepclean distclean
.DELETE_ON_ERROR:

all: help

help:
	@echo 'make build       Build all PDFs'
	@echo 'make view <dir>  Build and open one PDF (e.g. make view exercises)'
	@echo 'make zip         Package the PDFs in $(ARCHIVE)'
	@echo 'make clean       Remove temporary LaTeX files'
	@echo 'make distclean   Also remove the PDFs and archive'

build: $(PDFS)

$(filter sessions/%,$(PDFS)): sessions/session_style.sty figures/logos/logomeilX.png
sessions/session1/session1.pdf: sessions/session1/workspace_org.png
$(filter exercises/%,$(PDFS)): exercises/exercise_style.sty
$(filter projects/%,$(PDFS)): projects/project_style.sty $(wildcard figures/figures/*/drawing.png)

# Resolve relative paths from each document's directory and run twice for references.
%.pdf: %.tex
	@echo "Building $@"
	@cd $(@D) && for pass in 1 2; do \
		$(PDFLATEX) $(<F) >/dev/null || { tail -n 30 $(<F:.tex=.log); exit 1; }; \
	done

VIEW_DIR := $(word 2,$(MAKECMDGOALS))
VIEW_PDF := $(patsubst %.tex,%.pdf,$(wildcard $(VIEW_DIR)/*.tex))

view:
	@test -n "$(VIEW_DIR)" && test $(words $(VIEW_PDF)) -eq 1 || \
		{ echo 'Usage: make view <directory containing one .tex file>'; exit 1; }
	@$(MAKE) --no-print-directory $(VIEW_PDF)
	@$(VIEWER) $(VIEW_PDF)

zip: build
	zip -j -FS $(ARCHIVE) $(PDFS)

clean deepclean:
	@rm -f $(foreach ext,$(EXTS),$(SOURCES:.tex=.$(ext)))

distclean: clean
	@rm -f $(PDFS) $(ARCHIVE)
