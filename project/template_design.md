# Template design — why the papers repo looks the way it does

**What this is:** the rationale behind the `intracardiac-papers` house style and layout,
recorded so the choices don't have to be re-derived.

## Goal

The papers are portfolio pieces demonstrating that a signal-processing skill set transfers
into the biomedical / physiology domain; they are unlikely to be submitted to a specific
journal. So the template targets the **common denominator** of biomedical / physiology
papers — it should read as credibly domain-native without being tied to any one venue's
house class.

## Journal audit

Three venues were audited from papers on hand (in `intracardiac-platform/references/`):

| Venue | Abstract | Sections | Refs | Figs / Tables |
|---|---|---|---|---|
| Frontiers in Physiology (Sánchez 2021) | unstructured | unnumbered IMRaD | author–year | 7 / 0 |
| PLOS ONE (Okenov 2024) | unstructured | IMRaD | numeric | 19 / 3 |
| Computers in Biology & Medicine (Rodrigo 2022) | structured | numbered IMRaD | numeric | 9 / 7 |

The shared skeleton across all three: a title + numbered-affiliation author block →
abstract → keywords → Introduction → Materials & Methods → Results → Discussion →
(Conclusions) → back-matter (Data Availability, Author Contributions, Funding,
Acknowledgments, Competing Interests) → References. The variation is cosmetic (numbered vs.
unnumbered sections, one vs. two columns, structured vs. unstructured abstract).

The Rodrigo 2022 CBM paper — *Atrial fibrillation signatures on intracardiac electrograms
identified by deep learning* — is the closest structural analog to our own Phase-1 work,
and the best single model to imitate.

## Decisions

- **`.sty` on `article`, not a custom `.cls`.** A package (`style/myocard-labs.sty`)
  captures the common-denominator look on top of the rock-solid `article` class. It is
  lower-maintenance than a class and stays trivially swappable to a real journal class if a
  paper ever needs one. A `.cls` earns its cost only when permanently mimicking one
  journal's layout, which is not the goal.
- **Numbered IMRaD, numeric citations in cited order** (Vancouver-style) — the biomedical
  default (CBM / PLOS), via biblatex `numeric-comp` with `sorting=none`.
- **Split IMRaD** — each body section is an `\input` fragment under `sections/`.
- **Main + appendix per paper.** The main manuscript keeps methodology + results readable;
  a separate `appendix.tex` carries the full nitty-gritty — exact configs, hyperparameters,
  preprocessing, and provenance — so the results are recreatable.
- **Provenance, not a regeneration script.** This is a LaTeX repo, so it ships no Python
  tooling or `requirements.txt`. Instead each paper's `provenance.tex` (rendered in the
  appendix) *records* the exact `myocard-labs` component versions and data used to produce
  the results. Bank hosting (leaning toward HuggingFace Datasets) is finalised at
  first-paper time.
- **Bibliography as a shared pool.** `shared.bib` holds every reference across all papers;
  biblatex prints only the entries a paper `\cite`s, so each paper's reference list is its
  own subset (e.g. CLOCS appears only in the phase-5 paper). Truly paper-specific
  references can go in a per-paper `local.bib`. See
  [../docs/authoring.md](../docs/authoring.md).

## Deviations from the original Step-7 plan

The `intracardiac-platform` refactor checklist originally specified a per-paper
`reproduce.sh` + `requirements.txt`. Those were dropped to keep this a pure-LaTeX repo; the
`provenance.tex` record replaces them, and a `Makefile` was added for building all papers.
The first slug is `phase1-5` (not `phase1`), since the first paper is expected to cover the
Phase-1.5 synthetic-realism work.
