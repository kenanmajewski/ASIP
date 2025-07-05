
VIEWER ?= $(shell command -v xdg-open >/dev/null 2>&1 && echo xdg-open || echo open)

SESSIONS := sessions/*/*
TEX_SRCS := $(wildcard $(SESSIONS).tex)
PDFS     := $(TEX_SRCS:.tex=.pdf)

EXTS     := aux log out toc lof lot bbl blg fls fdb_latexmk bcf synctex.gz gz

# --- PHONIES ---
.PHONY:  all build deepclean clean distclean help view

all: help

# Build all PDFs
build: $(PDFS)

# Pattern rule: build sessions/<name>/<name>.pdf from sessions/<name>/<name>.tex
%.pdf: %.tex
	@echo "⮕ Building $@"
	pdflatex -interaction=nonstopmode -halt-on-error -output-directory=$(@D) $< >/dev/null
	pdflatex -interaction=nonstopmode -halt-on-error -output-directory=$(@D) $< >/dev/null


# --- VIEW ---
SESSION := $(word 2,$(MAKECMDGOALS))

%:
	@:

view:
	@if [ -z "$(SESSION)" ]; then \
	  echo "Usage: make view <session-folder> (e.g. make view session1)"; exit 1; \
	fi
	@if [ ! -f sessions/$(SESSION)/$(SESSION).tex ]; then \
	  echo "sessions/$(SESSION)/$(SESSION).tex not found"; exit 1; \
	fi
	@# Build if PDF is missing or out of date
	@echo "⮕ Ensuring PDF is up to date"
	@make -s sessions/$(SESSION)/$(SESSION).pdf
	@echo "⮕ Opening sessions/$(SESSION)/$(SESSION).pdf"
	@$(VIEWER) sessions/$(SESSION)/$(SESSION).pdf


# --- CLEANUP ---
deepclean:
	@echo "⮕ Deep-cleaning all LaTeX artifacts"
	rm -f $(foreach e,$(EXTS),$(addsuffix .$(e),$(SESSIONS)))

clean:
	@echo "⮕ Removing auxiliary files"
	find sessions -type f \( -name '*.aux' -o -name '*.log' -o -name '*.out' -o -name '*.toc' \) -delete


distclean: clean
	@echo "⮕ Removing PDFs"
	find sessions -type f -name '*.pdf' -delete

# --- ZIP ---
ZIP_NAME := sessions.zip

zip: build
	@echo "⮕ Creating archive: $(ZIP_NAME)"
	@zip -j $(ZIP_NAME) $(PDFS)


# --- HELP ---
help:
	@echo "Usage:"
	@echo "  make build			Build all session PDFs"
	@echo "  make view <session>      	Build & open sessions/<session>/<session>.pdf"
	@echo "  make clean      		Remove .aux, .log, .out, .toc files"
	@echo "  make distclean  		Remove aux files AND PDFs"
	@echo "  make zip               Create ZIP archive of all PDFs"
	@echo "  make help       		Show this message"