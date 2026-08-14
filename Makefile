PANDOC := pandoc
PDF_ENGINE := xelatex
SOURCE := README.md
FILTER := templates/cv-header.lua
BUILD := build
STYLES := modern
PDFS := $(STYLES:%=$(BUILD)/cv-%.pdf)

.PHONY: pdf clean

pdf: $(PDFS)

$(BUILD)/cv-%.pdf: $(SOURCE) templates/%.tex $(FILTER) | $(BUILD)
	$(PANDOC) $(SOURCE) --standalone --pdf-engine=$(PDF_ENGINE) --lua-filter=$(FILTER) --template=templates/$*.tex -o $@

$(BUILD):
	mkdir -p $@

clean:
	rm -f $(PDFS)
