# Variable para el nombre del ejecutable
EXECUTABLE = mi_programa

# Regla por defecto
all: $(EXECUTABLE)

# Regla para construir el ejecutable
$(EXECUTABLE): main.c
gcc -o $(EXECUTABLE) main.c

# Regla para limpiar
clean:
rm -f $(EXECUTABLE)

.PHONY: all clean
