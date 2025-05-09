SESSIONS := sessions/*/*
EXTS     := aux log out toc lof lot bbl blg fls fdb_latexmk bcf synctex.gz gz

# --- PHONIES ---
.PHONY:  deepclean

# --- CLEANUP ---
deepclean:
	@echo "⮕ Deep-cleaning all LaTeX artifacts"
	rm -f $(foreach e,$(EXTS),$(addsuffix .$(e),$(SESSIONS)))

