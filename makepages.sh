#!/bin/bash


echo > pages.tex

for f in $@ ; do
	title=$( pdfinfo $f | grep Title: | sed 's/Title: *//' )
	echo "\\addcontentsline{toc}{chapter}{$title}" >> pages.tex
	echo "\\includepdf[pages=-, pagecommand={\thispagestyle{plain}}]{$f}" >> pages.tex
	echo >> pages.tex
done
