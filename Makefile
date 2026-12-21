# Compile le rapport et la soutenance depuis la racine du dépôt.
.PHONY: all rapport soutenance clean

all: rapport soutenance

rapport:
	rm -f rapport/rapport.pdf
	$(MAKE) -C rapport

soutenance:
	cd soutenance && latexmk -pdf -interaction=nonstopmode presentation.tex

clean:
	$(MAKE) -C rapport clean
	cd soutenance && latexmk -C
