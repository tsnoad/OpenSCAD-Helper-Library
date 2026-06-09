# Simple Makefile wrapper for build.py
PYTHON = python3
BUILD_SCRIPT = ./build.py

.PHONY: all list clean

all:
	$(PYTHON) $(BUILD_SCRIPT) build

list:
	$(PYTHON) $(BUILD_SCRIPT) list

clean:
	$(PYTHON) $(BUILD_SCRIPT) clean

# Allow building specific targets
%:
	$(PYTHON) $(BUILD_SCRIPT) build $@