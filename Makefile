
MS=MuseScore-Studio-4.6.3.252940956-x86_64.AppImage

all: Brüserberg\ Trio\ spiller\ julen\ inn.pdf

%.pdf: %.mscz
	$(MS) -o "$@" "$<"

pages.tex: $(patsubst %.mscz,%.pdf,$(wildcard *.mscz))
	./makepages.sh $^

Brüserberg\ Trio\ spiller\ julen\ inn.pdf: Brüserberg\ Trio\ spiller\ julen\ inn.tex pages.tex tree.pdf
	xelatex --shell-escape "$<"
	xelatex --shell-escape "$<"
