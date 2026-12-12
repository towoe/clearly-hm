# Build, check and preview the clearly-hm Typst theme.

set positional-arguments

# Package version, read from `typst.toml`.
version := `sed -n 's/^version = "\(.*\)"/\1/p' typst.toml`

# Typst files that use the package.
documents := "template/slides.typ examples/feature-overview.typ examples/variants.typ"

# Preview images for the README.
mod examples

[private]
default:
    @just --justfile {{ justfile() }} --list --unsorted

# Compile the template and the examples against this checkout.
build:
    #!/usr/bin/env bash
    set -euo pipefail
    for doc in {{ documents }}; do
      {{ just_executable() }} --justfile {{ justfile() }} typst compile "$doc"
    done

# Check formatting, and compile everything with warnings as errors, except
# for missing fonts.
check:
    #!/usr/bin/env bash
    set -euo pipefail
    git ls-files -z '*.typ' | xargs -0 typstyle --check
    for doc in {{ documents }}; do
      out=$({{ just_executable() }} --justfile {{ justfile() }} typst compile "$doc" 2>&1) \
        || { echo "$out"; exit 1; }
      if grep '^warning' <<<"$out" | grep -qv 'unknown font family'; then
        echo "$out"
        exit 1
      fi
    done

# Format all tracked Typst files.
[group("dev")]
fmt:
    git ls-files -z '*.typ' | xargs -0 typstyle --inplace

# Run `typst` with `args`, resolving `@preview/clearly-hm` to this checkout.
[group("dev")]
typst *args:
    #!/usr/bin/env bash
    set -euo pipefail
    tmp=$(mktemp -d)
    trap 'rm -rf "$tmp"' EXIT
    mkdir -p "$tmp/preview/clearly-hm"
    ln -s "{{ justfile_directory() }}" "$tmp/preview/clearly-hm/{{ version }}"
    typst "$@" --package-path "$tmp"
