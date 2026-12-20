#!/bin/bash
set -euxo pipefail

# conda-forge does not ship static libraries.
cmake ${CMAKE_ARGS} -S . -B build \
    -DBUILD_STATIC_LIBS=OFF \
    -DBUILD_EXAMPLES=OFF \
    -DBUILD_MANPAGES=OFF
cmake --build build -j${CPU_COUNT}
cmake --install build
