# LaTeX + VS Code setup and build guide

Everything needed to set up the LaTeX toolchain, wire up VS Code, and build the papers in
this repository. Written for Ubuntu; about 15 minutes for a first-time setup.

---

## 1. Install the TeX toolchain

Curated install — covers everything the `myocard-labs` house style needs (~1–2 GB):

```bash
sudo apt update
sudo apt install \
  texlive-latex-recommended texlive-latex-extra \
  texlive-science texlive-fonts-recommended \
  texlive-bibtex-extra biber latexmk
```

- **`latexmk`** — the build driver; runs `pdflatex` and the bibliography tool as many
  passes as needed, in the right order.
- **`biber`** — bibliography backend for the numeric `biblatex` style the house style uses.
- **the `*-recommended` / `*-extra` / `science` sets** — the packages the template pulls in
  (`authblk`, `booktabs`, `siunitx`, `cleveref`, `hyperref`, `microtype`, …).

Prefer never to hit a "missing `.sty`" error? `sudo apt install texlive-full` (~5–7 GB).

Verify:

```bash
pdflatex --version    # → "TeX Live 20XX/..."
latexmk --version
biber --version
```

## 2. Install the VS Code extension

**LaTeX Workshop** (`James-Yu.latex-workshop`) — the standard. Search it in the Extensions
panel and Install, or:

```bash
code --install-extension James-Yu.latex-workshop
```

It auto-detects `latexmk`, builds on save, previews the PDF in-editor, and wires up SyncTeX
(click to jump between source and PDF).

## 3. Configure it (global user settings)

We don't commit `.vscode/` to the repos, so these go in your **User** settings.
`Ctrl+Shift+P` → *Preferences: Open User Settings (JSON)*, then merge in:

```json
{
  "latex-workshop.latex.autoBuild.run": "onSave",
  "latex-workshop.view.pdf.viewer": "tab",
  "latex-workshop.latex.autoClean.run": "onBuilt"
}
```

The default build recipe is already `latexmk` with SyncTeX enabled — no custom toolchain
configuration needed.

## 4. Smoke test

Make a scratch `hello.tex` anywhere, open it, and save (or `Ctrl+Alt+B`):

```latex
\documentclass{article}
\begin{document}
Hello, biomedical world. Mass--energy: $E = mc^2$.
\end{document}
```

The PDF should open in a side tab. `Ctrl`+click between source and PDF confirms SyncTeX.

## 5. Formatter + linter (optional)

**Linter — `chktex`** (its own package):

```bash
sudo apt install chktex
```

**Formatter — `latexindent`.** There is no standalone `latexindent` package on Ubuntu; it
ships inside `texlive-extra-utils`:

```bash
sudo apt install texlive-extra-utils
latexindent --version
```

`latexindent` is a Perl script; if it errors about a missing module at runtime, add the
dependencies explicitly:

```bash
sudo apt install libyaml-tiny-perl libfile-homedir-perl liblog-log4perl-perl liblog-dispatch-perl
```

LaTeX Workshop's *Format Document* uses `latexindent` by default. If you'd rather skip the
Perl dependency, [`tex-fmt`](https://github.com/WGUNDERWOOD/tex-fmt) (a fast Rust formatter,
also supported by LaTeX Workshop) is a drop-in alternative.

---

## 6. Building the papers

Each paper lives in `papers/<slug>/` and has two build targets: `main.tex` (the manuscript)
and `appendix.tex` (the supplementary detail). A per-paper `.latexmkrc` makes the shared
`style/myocard-labs.sty` and the root `shared.bib` resolve automatically — you don't
configure any paths by hand.

### In VS Code (single paper)

LaTeX Workshop **is** the build engine — it does not register a generic VS Code build task
(so `Ctrl+Shift+B` won't find one; see below if you want that). To build the paper you're
editing:

- **`Ctrl+Alt+B`**, or the TeX badge in the sidebar → *Build LaTeX project*, or just
  **save** — build-on-save is enabled by the settings in §3.

LaTeX Workshop builds the *root* document of whatever file is active. Both `main.tex` and
`appendix.tex` are roots (each has its own `\documentclass`). When you're editing a section
fragment under `sections/`, add a magic comment at the top so a build from that file targets
the right root:

```latex
% !TEX root = ../main.tex
```

### From the command line (single paper or all papers)

```bash
# one paper (builds both main.tex and appendix.tex, via its .latexmkrc default files):
cd papers/phase1-5 && latexmk

# every paper, from the repo root:
make            # build all
make clean      # remove aux files (keeps PDFs)
make distclean  # also remove built PDFs
```

`make papers/<slug>/` builds just that one paper. The `Makefile` simply loops over
`papers/*/` and runs `latexmk` in each, so new papers are picked up automatically.

### Optional — a `Ctrl+Shift+B` build task in VS Code

If you want VS Code's generic build task (`Ctrl+Shift+B`) to build every paper, add a
**personal** task file. `.vscode/` is git-ignored in this repo, so this stays your local
config and is never committed:

```jsonc
// .vscode/tasks.json  (local, git-ignored — personal config)
{
  "version": "2.0.0",
  "tasks": [
    {
      "label": "Build all papers",
      "type": "shell",
      "command": "make",
      "options": { "cwd": "${workspaceFolder}" },
      "group": { "kind": "build", "isDefault": true },
      "problemMatcher": []
    },
    {
      "label": "Clean all papers",
      "type": "shell",
      "command": "make clean",
      "options": { "cwd": "${workspaceFolder}" },
      "problemMatcher": []
    }
  ]
}
```

With that in place, `Ctrl+Shift+B` runs *Build all papers*. (This assumes the
`intracardiac-papers` repo is your VS Code workspace root; if you open the parent folder
instead, point `cwd` at the repo.)
