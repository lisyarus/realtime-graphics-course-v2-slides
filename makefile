PDFLATEX=lualatex -shell-escape -interaction=nonstopmode -halt-on-error

.ONESHELL:

all: pdf/lecture01.pdf pdf/practice01.pdf
all: pdf/lecture02.pdf pdf/practice02.pdf
all: pdf/lecture03.pdf pdf/practice03.pdf
all: pdf/lecture04.pdf pdf/practice04.pdf
all: pdf/lecture05.pdf pdf/practice05.pdf
all: pdf/homework01.pdf
all: pdf/lecture06.pdf pdf/practice06.pdf
all: pdf/lecture07.pdf pdf/practice07.pdf
all: pdf/lecture08.pdf pdf/practice08.pdf
all: pdf/lecture09.pdf pdf/practice09.pdf
all: pdf/homework02.pdf
all: pdf/lecture10.pdf pdf/practice10.pdf
all: pdf/lecture11.pdf pdf/practice11.pdf
all: pdf/lecture12.pdf pdf/practice12.pdf
all: pdf/lecture13.pdf pdf/practice13.pdf
all: pdf/homework03.pdf
all: pdf/lecture14.pdf pdf/practice14.pdf

pdf/%.pdf: source/%/source.tex source/%/images/*.png
	mkdir -p build/$(@F)
	ls build/$(@F)/images || ln -sv ../../source/$*/images build/$(@F)/images
	cd build/$(@F) && $(PDFLATEX) ../../$< && $(PDFLATEX) ../../$< && mv source.pdf ../../$@

.PHONY: clean
clean:
	rm -rf *.pdf build/*
