# Changelog

All notable changes to `intracardiac-papers` are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/). Future work is tracked separately
in [project/roadmap.md](project/roadmap.md).

## [0.1.0] — 2026-07-07

First release: the LaTeX home for every paper, scaffolded so the writing has a home. No
paper is written yet — drafting begins post-Phase-1.5.

### Added

- **House style** — `style/myocard-labs.sty`, a venue-neutral biomedical / physiology
  package on `article` (numbered IMRaD, unstructured abstract, numeric citations in cited
  order), targeting the common denominator of the audited journals rather than one venue.
- **Paper layout** — the `papers/<slug>/` convention: `main.tex` (manuscript) +
  `appendix.tex` (full recreate-it detail) sharing `sections/` (split IMRaD), `figures/`
  (static assets from `egm-studio-render`), and `provenance.tex` (records the component
  versions used, in place of a regeneration script). First slug `phase1-5` is stubbed and
  compiles.
- **Bibliography** — `shared.bib` as a shared pool; each paper's reference list is only
  what it cites (biblatex numeric).
- **Build** — a `Makefile` that builds every paper (`make`, `make clean`, `make
  distclean`); a per-paper `.latexmkrc` resolving the shared style + bibliography.
- **Docs** — `docs/latex-setup.md` (toolchain + VS Code + building), `docs/authoring.md`
  (adding a paper + the bibliography model), and `project/template_design.md` (the
  biomedical-journal audit behind the house style).

[0.1.0]: https://github.com/myocard-labs/intracardiac-papers/releases/tag/v0.1.0
