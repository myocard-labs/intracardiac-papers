# intracardiac-papers

LaTeX source for the intracardiac-EGM fibrosis-detection papers. A **pure-LaTeX**
repository: each paper is a `main.tex` manuscript plus an `appendix.tex` carrying the full
detail needed to recreate its results. Figures are static assets produced by the
`egm-studio-render` CLI. There is no Python or data-regeneration tooling in the repo —
building is just LaTeX (`latexmk`, wrapped by a `Makefile`).

## Layout

```
shared.bib              # bibliography pool — each paper cites a subset
style/myocard-labs.sty  # venue-neutral biomedical / physiology house style
papers/<slug>/          # one directory per paper
  main.tex              #   the manuscript (methodology + results)
  appendix.tex          #   supplementary detail (everything to recreate results)
  sections/             #   split-IMRaD \input fragments
  figures/              #   static figure assets (from egm-studio-render)
  provenance.tex        #   software versions + data references (rendered in the appendix)
Makefile                # `make` builds every paper
```

The first paper slug is `phase1-5` (the Phase-1.5 synthetic-realism paper); further slugs
(`phase2-multiclass`, methods papers) are added the same way.

## Building

Full toolchain + editor setup: [docs/latex-setup.md](docs/latex-setup.md).

```bash
make                    # build every paper (main + appendix)
make papers/phase1-5/   # just one
make clean              # remove aux files  ·  make distclean  # also remove PDFs
```

In VS Code (LaTeX Workshop): open a paper's `main.tex` and save, or press `Ctrl+Alt+B`.

## Conventions

- **Bibliography** — `shared.bib` is a shared pool; a paper's reference list is only what
  it `\cite`s. See [docs/authoring.md](docs/authoring.md).
- **No PyPI, no Python** — this is a LaTeX-only repo; the component software versions used
  to produce each paper are *recorded* in that paper's `provenance.tex`, not regenerated
  here. The paper repo is the project's publishing milestone.
- **Design rationale** — the biomedical-journal audit behind the house style is in
  [project/template_design.md](project/template_design.md).
- **History** — release notes in [CHANGELOG.md](CHANGELOG.md); future work in
  [project/roadmap.md](project/roadmap.md).
