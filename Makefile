CC = gcc

EXEC = snake

CFLAGS = -Wall -Wextra -Iinclude

# Liste des fichiers objects de façon automatique
SRC = $(wildcard src/*.c) \
      $(wildcard src/core/*.c) \
      $(wildcard src/ui/*.c) \
      $(wildcard src/gameplay/*.c)

OBJ = $(SRC:.c=.o)

LDFLAGS = -lSDL2

all: $(EXEC)

$(EXEC): $(OBJ)
	$(CC) $(OBJ) -o $(EXEC) $(LDFLAGS)

# Compilation de chaque fichier .c en .o
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(OBJ) $(EXEC)

run: $(EXEC)
	./$(EXEC)
