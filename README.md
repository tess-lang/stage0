# stage0

Portable, single-file C11 bootstrap seed for the self-hosted **Tess** compiler.

Generated from upstream Tess commit `fbb6254` via `tess build publish-stage0`.

## Building Stage 0 (`tess0`)

Requires only a C11 compiler (`cc` / `gcc` / `clang`) and `xz`:

```bash
./build.sh        # verifies tess0.c.xz.sha256 and compiles ./tess0
# or:
make              # equivalent Makefile target
# or manually:
xz -dc tess0.c.xz | cc -std=c11 -O1 -x c - -lm -o tess0
```

Then build the full self-hosted Tess compiler in the main Tess repository (`https://github.com/tess-lang/tess`):

```bash
/path/to/tess0 build
# or run the full 3-stage fixed-point bootstrap:
/path/to/tess0 build bootstrap
```
