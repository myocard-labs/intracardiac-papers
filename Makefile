# intracardiac-papers --- build every paper (main + appendix) under papers/*/.
#
# Each paper's .latexmkrc sets PDF mode and its default files (main.tex + appendix.tex),
# so running `latexmk` with no arguments inside a paper directory builds both documents.
#
#   make                    build every paper
#   make papers/phase1-5/   build just that one paper
#   make clean              remove LaTeX aux files from every paper (keeps PDFs)
#   make distclean          also remove the built PDFs
#
# Requires a TeX toolchain + latexmk + biber (see docs/latex-setup.md).

.RECIPEPREFIX = >

PAPERS := $(wildcard papers/*/)

.PHONY: all clean distclean $(PAPERS)

all: $(PAPERS)

$(PAPERS):
> @echo "==> building $@"
> @cd "$@" && latexmk

clean:
> @for p in $(PAPERS); do echo "==> cleaning $$p"; ( cd "$$p" && latexmk -c ); done

distclean:
> @for p in $(PAPERS); do echo "==> distcleaning $$p"; ( cd "$$p" && latexmk -C ); done
