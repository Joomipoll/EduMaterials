BOOKS := linear_algebra math_analysis
BOOK ?= $(BOOKS)
BOOK_LANG ?= ru

.PHONY: all pdf clean

all: pdf

pdf:
	@set -e; for book in $(BOOK); do \
		echo "Building $$book (lang: $(BOOK_LANG))..."; \
		mkdir -p "$$book/_build/chapters/$(BOOK_LANG)"; \
		(cd "$$book/_build" && \
			TEXINPUTS="../:../../assets/latex/:$$TEXINPUTS" lualatex -interaction=nonstopmode "../main-$(BOOK_LANG).tex" && \
			TEXINPUTS="../:../../assets/latex/:$$TEXINPUTS" lualatex -interaction=nonstopmode "../main-$(BOOK_LANG).tex"); \
	done

clean:
	git clean -fdX
