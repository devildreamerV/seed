#!/usr/bin/env bash
set -e

# 默认参数
BUILD_TYPE=Debug
ENABLE_TEST=OFF

# 解析参数
while [[ $# -gt 0 ]]; do
    case "$1" in
        --release)
            BUILD_TYPE=Release
            ;;
        --test)
            ENABLE_TEST=ON
            ;;
        *)
            echo "Unknown option: $1"
            exit 1
            ;;
    esac
    shift
done

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD_DIR="$ROOT_DIR/build"

echo "== Seed Build =="
echo "Build type : $BUILD_TYPE"
echo "Tests      : $ENABLE_TEST"
echo ""

mkdir -p "$BUILD_DIR"
cd "$BUILD_DIR"

IS_MULTI_CONFIG=OFF

cmake -G 2>/dev/null | grep -q "Visual Studio\|Xcode" && IS_MULTI_CONFIG=ON

CMAKE_ARGS=(
    "-DSEED_BUILD_TESTS=$ENABLE_TEST"
)

if [[ "$IS_MULTI_CONFIG" == "OFF" ]]; then
    CMAKE_ARGS+=("-DCMAKE_BUILD_TYPE=$BUILD_TYPE")
fi

cmake .. "${CMAKE_ARGS[@]}"

if [[ "$IS_MULTI_CONFIG" == "ON" ]]; then
    cmake --build . --config "$BUILD_TYPE"
else
    cmake --build .
fi

echo ""
echo "Build done ✔"
