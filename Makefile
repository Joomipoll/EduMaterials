BOOKS := linear_algebra math_analysis

.PHONY: all pdf clean preview $(BOOKS)

all: pdf

pdf: $(BOOKS)

$(BOOKS):
	cd $@ && quarto render --to pdf

preview:
	@echo "Usage: make preview BOOK=t1"
	@test -n "$(BOOK)" || (echo "Set BOOK=..." && exit 1)
	cd $(BOOK) && quarto preview

check:
	@for d in $(BOOKS); do \
		test -f "$$d/_quarto.yml" || { echo "Missing $$d/_quarto.yml"; exit 1; }; \
	done
	@echo "All books look OK"

clean:
	for d in $(BOOKS); do (cd $$d && rm -rf _book); done
