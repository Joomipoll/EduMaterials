BOOKS := linear_algebra math_analysis
LANG ?= en

ifeq ($(LANG),en)
	PROFILE_FLAG :=
else
	PROFILE_FLAG := --profile $(LANG)
endif

.PHONY: all pdf clean preview check $(BOOKS)

all: pdf

pdf: $(BOOKS)

$(BOOKS):
	cd $@ && quarto render --to pdf $(PROFILE_FLAG)

preview:
	@test -n "$(BOOK)" || (echo "Usage: make preview BOOK=linear_algebra [LANG=en|ru|no]" && exit 1)
	cd $(BOOK) && quarto preview $(PROFILE_FLAG)

check:
	@for d in $(BOOKS); do \
		test -f "$$d/_quarto.yml" || { echo "Missing $$d/_quarto.yml"; exit 1; }; \
	done
	@echo "All books look OK"

clean:
	for d in $(BOOKS); do (cd $$d && rm -rf _book); done
