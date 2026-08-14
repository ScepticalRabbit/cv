# Building the PDF CV

## Install prerequisites (Ubuntu/Debian)

```sh
sudo apt update
sudo apt install pandoc texlive-xetex texlive-latex-extra texlive-fonts-recommended latexmk
```

The templates use XeLaTeX and the TeX Gyre fonts supplied by these packages.

## Build all PDF styles

From the repository root:

```sh
make pdf
```

This creates `build/cv-modern.pdf`, a sans-serif CV with deep emerald accents.

To build the PDF directly:

```sh
make build/cv-modern.pdf
```

## Build directly with Pandoc

The Makefile runs Pandoc with XeLaTeX, the modern template, and a small filter that centres the title/contact block. The equivalent command is:

```sh
pandoc README.md --standalone --pdf-engine=xelatex \
  --lua-filter=templates/cv-header.lua \
  --template=templates/modern.tex \
  -o build/cv-modern.pdf
```

## Clean generated PDFs

```sh
make clean
```
