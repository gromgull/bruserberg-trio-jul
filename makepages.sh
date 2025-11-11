#!/bin/bash


echo > pages.tex

i=0
for f in $@ ; do
	title=$( pdfinfo $f | grep Title: | sed 's/Title: *//' )
	echo "\\includepdf[pages=-, pagecommand={\thispagestyle{plain}}, addtotoc={1, chapter, 1, {$title}, label$i}]{$f}" >> pages.tex
	echo >> pages.tex
	i=$(expr $i + 1)
done
