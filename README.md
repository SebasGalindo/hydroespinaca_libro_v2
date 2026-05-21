# HydroEspinaca — Compilación del libro (LaTeX)

Repositorio del documento LaTeX del proyecto HydroEspinaca. El archivo principal es `main.tex` en la raíz del repositorio.

## 🚀 Compilación en VS Code (Recomendado)

Este proyecto está configurado para compilarse automáticamente con **LaTeX Workshop** usando **pdflatex + biber**.

### Inicio Rápido
1. Abre el proyecto en VS Code
2. Abre `main.tex`
3. Guarda el archivo (`Ctrl+S`)
4. ¡El PDF se generará automáticamente en `out/main.pdf`!

### Atajos de Teclado
- `Ctrl+Alt+B` - Compilar (pdflatex + biber + pdflatex × 2)
- `Ctrl+Alt+V` - Ver PDF
- `Ctrl+Alt+C` - Limpiar archivos auxiliares
- `Ctrl+Shift+B` - Ejecutar tarea de compilación

### Recetas Disponibles
Presiona `Ctrl+Shift+P` → "LaTeX Workshop: Build with recipe":
- **pdflatex ➞ biber ➞ pdflatex × 2** (predeterminada) - Con bibliografía
- **pdflatex simple** - Rápida, sin bibliografía  
- **latexmk** - Automática (puede tener conflictos)

---

## 💻 Compilación por Consola (Alternativa)

Si prefieres compilar desde la terminal:

```bash
# Compilación completa con bibliografía
cd /home/moredev/docs/Libro_HydroEspinaca_Modelo_IA
pdflatex -output-directory=out main.tex
biber --output-directory=out main
pdflatex -output-directory=out main.tex
pdflatex -output-directory=out main.tex

# O compilación rápida (sin actualizar bibliografía)
pdflatex -output-directory=out main.tex
```

## Contenido relevante
- `main.tex` — entrada principal del documento.
- `chapters/` — capítulos del libro.
- `bibliography/references.bib` — archivo de bibliografía.
- `src/` — imágenes y plantillas.
- `.latexmkrc` — configuración de `latexmk` (si existe).

## Requisitos

Necesitarás una distribución LaTeX y las utilidades habituales para compilar con `latexmk` y `biber`.

- Windows: MiKTeX o TeX Live para Windows. Recomiendo MiKTeX si quieres gestión automática de paquetes.
- WSL / Linux: TeX Live (paquetes mínimos o `texlive-full` si quieres todo).
- `latexmk` (script de Perl que automatiza compilaciones).
- `biber` (si el proyecto usa `biblatex`).
- Perl (normalmente ya está incluido con las distribuciones o con Strawberry Perl en Windows).

## Instalación rápida

### Windows (PowerShell o CMD)

1. Instala MiKTeX (https://miktex.org/) o TeX Live (https://tug.org/texlive/).
2. Abre `MiKTeX Console` y asegúrate de instalar o actualizar los paquetes: `biber`, `biblatex`, `latexmk` (si no está disponible instala `latexmk` vía Strawberry Perl o desde el repositorio de MiKTeX).
3. Añade `pdflatex`, `biber` y `latexmk` al PATH si es necesario.

### WSL / Ubuntu

Abre WSL y ejecuta (opción recomendada — conjuntos necesarios):

```bash
sudo apt update
sudo apt install -y texlive-latex-recommended texlive-latex-extra texlive-bibtex-extra texlive-fonts-recommended latexmk biber
```

O si prefieres instalar todo (ocupa bastante espacio):

```bash
sudo apt install -y texlive-full latexmk biber
```

## Comandos de compilación

Desde la raíz del repositorio (donde está `main.tex`) ejecuta:

```bash
latexmk -pdf main.tex
```

Comandos útiles adicionales:

```bash
latexmk -c    # Borra archivos auxiliares (mantiene PDF)
latexmk -C    # Borra PDF y auxiliares
```

Si quieres forzar una recompilación limpia:

```bash
latexmk -pdf -g main.tex
```

## Salida

Por la configuración puede generarse el PDF en `out/main.pdf` o en la raíz como `main.pdf`. Comprueba `.latexmkrc` si quieres cambiar la carpeta de salida.

## Solución de problemas comunes

- Si la bibliografía no aparece: instala `biber` y vuelve a ejecutar `latexmk -pdf main.tex`.
- Si faltan paquetes LaTeX: con MiKTeX habilita la instalación automática o usa el gestor de paquetes; en TeX Live instala los paquetes necesarios (p. ej., `texlive-latex-extra`).
- Errores de fuentes o gráficos: revisa las rutas en `\includegraphics{...}` y que los archivos existan en `src/img` o la ruta indicada.
- Si `latexmk` no se encuentra en Windows: instala Strawberry Perl y luego instalar `latexmk` vía CPAN, o añade `latexmk` de MiKTeX/TeX Live al PATH.

## Notas

- Revisa `main.tex` para ver qué back-end de bibliografía usa (`biblatex` + `biber` o `bibtex`).
- El repositorio incluye la estructura de capítulos en `chapters/` y recursos en `src/`.