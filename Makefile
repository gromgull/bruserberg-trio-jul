MS=MuseScore-Studio-4.6.3.252940956-x86_64.AppImage

%.pdf: %.mscz
	$(MS) -o "$@" "$<"


%.pdf: %.tex
	xelatex "$<"

pages.tex: $(patsubst %.mscz,%.pdf,$(wildcard *.mscz))
	echo > pages.tex

	for f in $< ; do
	   title = $( pdfinfo $f | grep Title: | sed 's/Title: *//' )
	   echo "\\addtocontents{$title}" >> pages.tex
	   echo "\\includepdf{$f}" >> pages.tex



Brüserberg\ Trio\ spiller\ julen\ inn.pdf: pages.tex
