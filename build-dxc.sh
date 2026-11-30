#!/usr/bin/env bash
SCRIPT_DIR="$(dirname "$(realpath $0)")"
cd "$SCRIPT_DIR"
REFERENCE="$(cat reference.txt)"
set -e
set -x
mkdir -p build/
mkdir -p output/
INSTALL_DIR="$SCRIPT_DIR/output"
cd build/
#git clone --recursive https://github.com/microsoft/DirectXShaderCompiler -b "$REFERENCE"
cd DirectXShaderCompiler
mkdir -p obj
cd obj
cmake .. -C ../cmake/caches/PredefinedParams.cmake -DCMAKE_BUILD_TYPE=Release -GNinja
ninja
DESTDIR="$INSTALL_DIR" cmake --build . --target install-distribution
cp lib/libdxil.so "$INSTALL_DIR/usr/local/lib/"
cd "$INSTALL_DIR/usr/local"
tar -cvf  ../../dxc.tar.gz -I 'gzip -9 -n' .

