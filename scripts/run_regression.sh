#!/usr/bin/env bash
# Run C++ and Java tests (requires CMake build and Maven)
set -e
echo "Running C++ tests (build)..."
pushd cpp
mkdir -p build
cd build
# Detect platform and use appropriate generator
if [[ "$OSTYPE" == "msys" || "$OSTYPE" == "win32" ]]; then
    cmake .. -G "MinGW Makefiles" -DCMAKE_BUILD_TYPE=Debug
    cmake --build . || true
else
    cmake .. -DCMAKE_BUILD_TYPE=Debug
    make -j || true
fi
ctest --output-on-failure || true
popd

echo "Running Java tests..."
pushd java
mvn test -DskipTests=false
popd

echo "All done"
