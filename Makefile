SRC_DIR := lox
OUT_DIR := out
MAIN    := Lox

SOURCES := $(shell find $(SRC_DIR) -name '*.java')

.PHONY: build run clean

build:
	javac -d $(OUT_DIR) $(SOURCES)

run: build
	java -cp $(OUT_DIR) $(MAIN)

clean:
	rm -rf $(OUT_DIR)
