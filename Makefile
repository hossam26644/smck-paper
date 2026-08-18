smck_paper.pdf: smck_paper.tex bibliography.bib
	rm -f *.aux *.toc smck_paper.pdf *.bbl *.blg *.log *.out
	pdflatex -shell-escape smck_paper.tex
	pdflatex -shell-escape smck_paper.tex
	bibtex smck_paper
	pdflatex -shell-escape smck_paper.tex
	pdflatex -shell-escape smck_paper.tex


clean:
	rm -f *.aux *.toc smck_paper.pdf *.bbl *.blg *.log *.out
