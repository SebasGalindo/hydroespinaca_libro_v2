# Configuración de latexmk para HydroEspinaca
# Este archivo sobrescribe la configuración global

# Directorio de salida
$out_dir = 'out';

# Usar pdflatex (modo 1) en lugar del modo global
$pdf_mode = 1;
$postscript_mode = 0;
$dvi_mode = 0;

# Comandos explícitos para evitar conflictos
$pdflatex = 'pdflatex %O %S';
$biber = 'biber %O %S';

# Limpieza automática desactivada (la hace VS Code)
$cleanup_mode = 0;

# Archivos a limpiar con latexmk -c
@generated_exts = qw(aux bbl bcf blg fdb_latexmk fls idx ilg ind lof log lot out run.xml synctex.gz toc exp);

# Prevenir errores de codificación
$ENV{'max_print_line'} = $ENV{'error_line'} = $ENV{'half_error_line'} = 254;
