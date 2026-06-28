# latexmkrc -- pins the build so local == Overleaf.
# Overleaf reads this file too, so the project ports unchanged.

$pdf_mode = 4;            # 4 = lualatex (modern fonts + full unicode)
$lualatex = 'lualatex -synctex=1 -interaction=nonstopmode -file-line-error %O %S';

# find the shared class/notation/illustrations in ./cls/
ensure_path('TEXINPUTS', './cls//');

$out_dir = 'build';      # keep aux files out of the source tree
$clean_ext = 'synctex.gz synctex.gz(busy) run.xml bbl fls fdb_latexmk';

# default targets when you run `latexmk` with no args
@default_files = ('notes/fundamentals.tex');
