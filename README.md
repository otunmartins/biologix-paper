# biologix-paper

Fairmeta manuscript: **Biologics AI: End-to-End Polymer Excipient Discovery with Agent-Backed Retrosynthesis**.

Repository: [github.com/muhammadhasyim/biologix-paper](https://github.com/muhammadhasyim/biologix-paper)

Companion to the insulin benchmark preprint ([insulin-ai](https://github.com/otunmartins/insulin-ai)).

## Build locally

Requires a TeX distribution with `fairmeta.cls` dependencies (included in this repo).

```bash
./compile_main.sh
```

Output: `main.pdf` (gitignored; regenerate with the script above).

## Overleaf

1. Create a new project → **Import from GitHub** (or upload this repository).
2. Set **Main document** to `main.tex`.
3. Set **Compiler** to **pdfLaTeX**.
4. Ensure `fairmeta.cls`, `main_imports.tex`, `references.bib`, and `figures/` are at the project root (default layout in this repo).
5. Recompile; run **Recompile from scratch** once if citations show as `[?]`.

No custom `TEXINPUTS` is required on Overleaf.

## Layout

```
main.tex              # manuscript (entry point)
main_imports.tex      # packages, colors, tcolorbox styles
references.bib        # bibliography
fairmeta.cls          # Fairmeta article class
figures/              # committed figure assets
compile_main.sh       # pdflatex + bibtex build
copy_figures.sh       # optional: refresh figures from insulin-ai runs
```

## Refreshing figures (optional)

`copy_figures.sh` copies campaign assets from a local [insulin-ai](https://github.com/otunmartins/insulin-ai) checkout. Edit `INSULIN_AI_ROOT` inside the script if your clone path differs.

## Code

Platform implementation: [github.com/otunmartins/insulin-ai](https://github.com/otunmartins/insulin-ai)
