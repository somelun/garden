TARGET   := build/garden
OBJDIR   := build/obj

CXX      ?= c++
CXXFLAGS := -std=c++17 -Wall -Wextra -Wshadow -pedantic -g -O0 -MMD -MP

SOURCES  := $(wildcard src/shared/*.cpp)

UNAME := $(shell uname -s)
ifeq ($(UNAME),Darwin)
    SOURCES += $(wildcard src/macos/*.mm)
    LDLIBS  := -framework Cocoa
else ifeq ($(UNAME),Linux)
    SOURCES += src/linux/linux.cpp
    LDLIBS  := -lX11
endif

OBJECTS := $(patsubst src/%,$(OBJDIR)/%.o,$(SOURCES))

.PHONY: all run clean

all: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $^ -o $@ $(LDLIBS)

$(OBJDIR)/%.o: src/%
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) -c $< -o $@

run: $(TARGET)
	cd build && ./garden

clean:
	rm -rf $(OBJDIR) $(TARGET)

-include $(OBJECTS:.o=.d)
