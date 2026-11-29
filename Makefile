.RECIPEPREFIX := >

CC = gcc
CFLAGS = -Wall -Wextra -std=c11

SRC = src
BIN = bin

.PHONY: all process_creation linker simple_program clean

all: process_creation linker simple_program

$(BIN):
>mkdir -p $(BIN)

process_creation: $(BIN)
>$(CC) $(CFLAGS) $(SRC)/process_creation.c -o $(BIN)/process_creation

linker: $(BIN)
>$(CC) $(CFLAGS) $(SRC)/file1.c $(SRC)/file2.c -o $(BIN)/linker_program

simple_program: $(BIN)
>$(CC) $(CFLAGS) $(SRC)/simple_program.c -o $(BIN)/simple_program

clean:
>rm -rf $(BIN)
