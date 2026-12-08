$pdf_mode = 5;       # 5 = xelatex -> xdv -> pdf
$dvi_mode = 0;
$postscript_mode = 0;

# Bare `latexmk` builds both languages, one after the other.
@default_files = ('resume-en.tex', 'resume-zh.tex');
