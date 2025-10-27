VIEWER ?= $(shell command -v xdg-open >/dev/null 2>&1 && echo xdg-open || echo open)
SEARCH_DIRS := sessions exercises projects figures
ZIP_NAME := LaTeX_Project_Archive.zip

# --- SOURCE DISCOVERY ---
ALL_TEX_SRCS := $(wildcard $(addsuffix /*/*.tex, $(SEARCH_DIRS)))
ALL_TEX_SRCS += $(wildcard $(addsuffix /*/*/*.tex, figures))
ALL_PDFS     := $(ALL_TEX_SRCS:.tex=.pdf)
EXTS     := aux log out toc lof lot bbl blg fls fdb_latexmk bcf synctex.gz

# --- PHONY TARGETS ---
.PHONY:  all build deepclean clean distclean help view zip

all: help

# --- PRIMARY TARGETS ---

# Build all PDFs in the project
build: $(ALL_PDFS)
	@echo "All documents are built."

# Create a ZIP archive of all generated PDFs
zip: build
	@echo "Creating archive: $(ZIP_NAME)"
	@zip -j $(ZIP_NAME) $(ALL_PDFS)

# --- PATTERN RULE (How to build a .pdf from a .tex) ---

# This rule matches any target ending in .pdf and builds it from the corresponding .tex file
%.pdf: %.tex
	@echo "Building $@"
	@mkdir -p $(@D)
	@pdflatex -interaction=nonstopmode -halt-on-error -output-directory=$(@D) $< >/dev/null
	@# Run twice to ensure cross-references (ToC, citations) are correct
	@pdflatex -interaction=nonstopmode -halt-on-error -output-directory=$(@D) $< >/dev/null


# --- DYNAMIC VIEW TARGET ---

# Allows 'make view' to not be treated as a file target.
# The '%' is a dummy target to catch the argument passed to 'view'.
%:
	@:

# Usage: make view sessions/session1 or make view exercises/session1
TARGET_DIR := $(word 2,$(MAKECMDGOALS))
TARGET_TEX := $(wildcard $(TARGET_DIR)/*.tex)
TARGET_PDF := $(TARGET_TEX:.tex=.pdf)

view:
	@if [ -z "$(TARGET_DIR)" ]; then \
	  echo "Usage: make view <directory> (e.g. 'make view sessions/session1')"; exit 1; \
	fi
	@if [ ! -d "$(TARGET_DIR)" ]; then \
	  echo "Error: Directory not found: '$(TARGET_DIR)'"; exit 1; \
	fi
	@if [ `echo $(words $(TARGET_TEX))` -ne 1 ]; then \
	  echo "Error: Expected exactly one .tex file in '$(TARGET_DIR)', but found `echo $(words $(TARGET_TEX))`."; exit 1; \
	fi
	@echo "⮕ Ensuring PDF is up to date: $(TARGET_PDF)"
	@$(MAKE) --no-print-directory $(TARGET_PDF)
	@echo "⮕ Opening $(TARGET_PDF)"
	@$(VIEWER) $(TARGET_PDF) > /dev/null 2>&1 &


# --- CLEANUP TARGETS ---

# Remove all temporary files defined in EXTS
deepclean:
	@echo "Deep-cleaning all LaTeX artifacts"
	@find $(SEARCH_DIRS) -type f \( $(subst  , -o ,$(patsubst %, -name '*.%',$(EXTS))) \) -delete

# A simpler clean, removing only the most common log/aux files
clean:
	@echo "Removing auxiliary files"
	@find $(SEARCH_DIRS) -type f \( -name '*.aux' -o -name '*.log' -o -name '*.out' -o -name '*.toc' \) -delete

# Remove temporary files AND all generated PDFs
distclean: deepclean
	@echo "Removing all PDF files"
	@find $(SEARCH_DIRS) -type f -name '*.pdf' -delete

# --- HELP ---

help:
	@echo "Usage: make [target]"
	@echo ""
	@echo "Targets:"
	@echo "  build       Build all .tex files in 'sessions', 'exercises' and 'projects'"
	@echo "  view <dir>  Build and open the PDF for a specific directory"
	@echo "              (e.g., 'make view sessions/session1' or 'make view exercises/session1')"
	@echo "  zip         Create a single .zip archive of all PDFs"
	@echo "  clean       Remove common temporary files (.aux, .log, etc.)"
	@echo "  deepclean   Remove all temporary LaTeX files"
	@echo "  distclean   Remove all temporary files AND all generated PDFs"
	@echo "  help        Show this help message"
