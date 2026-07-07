# latexmk config for papers/phase1-5/.
# Make the shared house style (../../style) and shared bibliography (../..)
# resolvable from this paper directory, for both `latexmk` on the CLI and
# LaTeX Workshop in VS Code.
$ENV{'TEXINPUTS'} = '../../style//:' . ($ENV{'TEXINPUTS'} // '') . ':';
$ENV{'BIBINPUTS'} = '../..:'         . ($ENV{'BIBINPUTS'} // '') . ':';

$pdf_mode = 1;                               # build PDF via pdflatex
$bibtex_use = 2;                             # run biber, and DO clean the generated .bbl on -c/-C
@default_files = ('main.tex', 'appendix.tex');   # `latexmk` (no args) builds both
