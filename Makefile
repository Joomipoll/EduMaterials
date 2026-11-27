# BOOKS := t1 t2 t3

.PHONY: all pdf clean preview $(BOOKS)

all: pdf

pdf: $(BOOKS)

$(BOOKS):
	cd $@ && quarto render --to pdf

preview:
	@echo "Usage: make preview BOOK=t1"
	@test -n "$(BOOK)" || (echo "Set BOOK=..." && exit 1)
	cd $(BOOK) && quarto preview

clean:
	for d in $(BOOKS); do (cd $$d && rm -rf _book); done
