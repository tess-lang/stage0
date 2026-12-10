CC ?= cc
OUT ?= ./tess0

.PHONY: all clean

all: $(OUT)

$(OUT): tess0.c.xz build.sh
	CC="$(CC)" ./build.sh "$(OUT)"

clean:
	rm -f "$(OUT)"
