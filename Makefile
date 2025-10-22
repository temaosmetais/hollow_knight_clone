CC = x86_64-w64-mingw32-gcc
TARGET = main.exe
SOURCE = $(wildcard src/*.c) 

COMPILE_COMMAND_FLAGS = -O1 -Wall -std=c99 -Wno-missing-braces \
                        -I include/ -L lib/ \
                        -lraylib -lopengl32 -lgdi32 -lwinmm -mwindows

.PHONY: all run clean

all:
	$(CC) $(SOURCE) -o $(TARGET) $(COMPILE_COMMAND_FLAGS)

run: all
	./$(TARGET)

clean:
	rm -f $(TARGET)
