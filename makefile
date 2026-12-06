MAIN = main.sil
PDF = Libro1.pdf
CHAPTERS = $(wildcard prologo.sil cap*.sil)

# Compilar el libro (ejecuta dos veces para actualizar indice y referencias)
all: $(PDF)

$(PDF): $(MAIN) $(CHAPTERS)
	sile $(MAIN) -o $@
	sile $(MAIN) -o $@

# Compilar y abrir automaticamente en Windows
ver: $(PDF)
	papers $(PDF)

# Limpiar archivos temporales y el PDF generado
clean:
	rm -f $(PDF) *.toc
