# Authoring guide — adding and writing a paper

How to start a new paper in `intracardiac-papers`, and how the bibliography works across
papers. For toolchain setup and building, see [latex-setup.md](latex-setup.md).

## Start a new paper

Copy the initial slug and rename it:

```bash
cp -r papers/phase1-5 papers/<new-slug>
```

Each slug is self-contained — `main.tex`, `appendix.tex`, `sections/`, `figures/`,
`provenance.tex`, and a `.latexmkrc` (which needs no editing; it resolves the shared style
and bibliography by relative path). Then:

1. Update the title / author block in `main.tex` and `appendix.tex`.
2. Write the body in `sections/*.tex` (each is `\input` by `main.tex`).
3. Drop figure assets into `figures/` (produced by `egm-studio-render`) and
   `\includegraphics` them.
4. Fill `provenance.tex` with the component versions + bank references used.
5. `make papers/<new-slug>/` to build.

Slug convention: `phase<N>-<topic>` (e.g. `phase1-5`, `phase2-multiclass`), or a
descriptive slug for a methods paper.

## Bibliography

`shared.bib` at the repo root is a **shared pool** of references. A paper's reference list
contains only the entries it actually `\cite`s — so you never trim the pool per paper:

- `\cite{sanchez2021}`, `\textcite{rodrigo2022}`, etc. pull entries into *this* paper's
  bibliography.
- Entries you don't cite are ignored. CLOCS, for example, can live in `shared.bib` but only
  appears in the phase-5 paper that cites it.
- References are numbered per paper, in order of first citation.

Add new references to `shared.bib` as you go — they don't affect any other paper unless
cited. For a reference that is only ever relevant to one paper, add a paper-local
`local.bib` and `\addbibresource{local.bib}` in that paper; biblatex searches both and
still prints only what's cited.
