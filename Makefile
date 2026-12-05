BOOKS := linear_algebra math_analysis
BOOK ?= $(BOOKS)
BOOK_LANG ?= en
# BOOK_LANG: I tried setting LANG, but that variable controls the system locale
QUARTO ?= quarto

ifeq ($(BOOK_LANG),en)
	PROFILE_FLAG :=
else
	PROFILE_FLAG := --profile $(BOOK_LANG)
endif

.PHONY: all pdf clean check preview

all: pdf

help:
	@echo "Targets:"
	@echo "		make pdf [BOOK=<name>] [BOOK_LANG=en|ru|no]	Render PDF(s)"
	@echo "		make preview BOOK=<name> [BOOK_LANG=en|ru|no]	Live preview a single book"
	@echo "		make check [BOOK_LANG=en|ru|no]				Verify tools and project files"
	@echo "		make clean										Remove build artifacts"
	@echo "Available books: $(BOOKS)"

pdf: check
	@set -e; for book in $(BOOK); do \
		case " $(BOOKS) " in *" $$book "*) ;; *) echo "Unknown book '$$book'. Choose from: $(BOOKS)"; exit 1 ;; esac; \
		echo "Rendering $$book (lang: $(BOOK_LANG))"; \
		(cd "$$book" && $(QUARTO) render --to pdf $(PROFILE_FLAG)); \
	done

check:
	@command -v $(QUARTO) >/dev/null 2>&1 || { echo "Quarto not found. Install it from https://quarto.org"; exit 1; }
	@command -v lualatex >/dev/null 2>&1 || { echo "LuaLaTeX not found. Install TeX Live or another TeX distribution."; exit 1; }
	@set -e; for book in $(BOOK); do \
		test -s "$$book/_quarto.yml" || { echo "Missing or empty $$book/_quarto.yml"; exit 1; }; \
		if [ "$(BOOK_LANG)" != "en" ]; then \
			test -s "$$book/_quarto-$(BOOK_LANG).yml" || { echo "Missing profile $$book/_quarto-$(BOOK_LANG).yml"; exit 1; }; \
		fi; \
	done
	@echo "Checks passed for: $(BOOK) (lang: $(BOOK_LANG))."

preview: check
	@test -n "$(BOOK)" && [ "$(words $(BOOK))" -eq 1 ] || { echo "Usage: make preview BOOK=linear_algebra [BOOK_LANG=ru]"; exit 1; }
	@case " $(BOOKS) " in *" $(BOOK) "*) ;; *) echo "Unknown book '$(BOOK)'. Choose from: $(BOOKS)"; exit 1 ;; esac
	cd "$(BOOK)" && $(QUARTO) preview --to pdf $(PROFILE_FLAG)

clean:
	@for book in $(BOOKS); do \
		rm -rf "$$book/_book" "$$book/.quarto"; \
		rm -f "$$book"/*.log "$$book"/*.aux "$$book"/*.toc "$$book"/*.out "$$book"/*.fls "$$book"/*.fdb_latexmk; \
	done