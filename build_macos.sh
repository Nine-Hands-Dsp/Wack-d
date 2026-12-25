#!/bin/bash
# Wackd (Nine Hands DSP) - compilation macOS (binaire universel). Prerequis : Xcode + CMake 3.22+
# Usage : ./build_macos.sh [install]   -> dist/Wackd.vst3 (install : ~/Library/Audio/Plug-Ins/VST3)
set -e
cd "$(dirname "$0")"
cmake -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release --parallel
rm -rf dist/Wackd.vst3; mkdir -p dist
cp -R build/Wackd_artefacts/Release/VST3/Wackd.vst3 dist/
codesign --force --deep -s - dist/Wackd.vst3 2>/dev/null || true
echo "Done : dist/Wackd.vst3"
if [ "$1" = "install" ]; then
  mkdir -p ~/Library/Audio/Plug-Ins/VST3; rm -rf ~/Library/Audio/Plug-Ins/VST3/Wackd.vst3
  cp -R dist/Wackd.vst3 ~/Library/Audio/Plug-Ins/VST3/ && xattr -cr ~/Library/Audio/Plug-Ins/VST3/Wackd.vst3 || true
  echo "Installe dans ~/Library/Audio/Plug-Ins/VST3"
fi
