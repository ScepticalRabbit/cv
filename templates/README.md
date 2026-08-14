# PDF templates

Run `make pdf` from the repository root to render the Markdown CV with Pandoc and XeLaTeX. The PDF is written to `build/cv-modern.pdf`.

`modern.tex` is a clean sans-serif layout with a deep emerald accent and compact `n / m` footer.

`cv-header.lua` centres the document title and its two following contact paragraphs, leaving `README.md` as ordinary Markdown.

To render the PDF directly, run `make build/cv-modern.pdf`.
