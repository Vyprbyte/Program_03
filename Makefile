# Compiler
CXX = g++
# Compiler flags
CXXFLAGS = -Wall -std=c++17 -ID:/msys64/ucrt64/include/SDL2 -Dmain=SDL_main
# Linker flags
LDFLAGS = -lmingw32 -mwindows -lSDL2main -lSDL2

# Target executable
TARGET = program03
# Source files
SRC = click.cpp   # <-- changed from main.cpp

# Default rule
all: $(TARGET)

$(TARGET): $(SRC)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(SRC) $(LDFLAGS)

# Convenience rule to run the program
run: $(TARGET)
	./$(TARGET)

# Clean object files / executable
clean:
	rm -f $(TARGET)
