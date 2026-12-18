#!/bin/bash
# Wack'd (NINE HANDS | DSP) - compilation locale macOS (binaire universel Apple Silicon + Intel)
# Prerequis : Xcode (ou "xcode-select --install"), CMake 3.22+ (brew install cmake), Git
# Usage : double-clic, ou  ./COMPILER-macOS.command "/chemin/du/dossier"   (defaut ~/Library/Audio/Plug-Ins/VST3)
set -e
cd "$(dirname "$0")"
DEST="${1:-$HOME/Library/Audio/Plug-Ins/VST3}"
command -v cmake >/dev/null || { echo "[ERREUR] CMake introuvable (brew install cmake)"; exit 1; }
echo "=== Configuration (le 1er passage telecharge JUCE 8.0.15) ==="
cmake -B build -DCMAKE_BUILD_TYPE=Release
echo "=== Compilation Release ==="
cmake --build build --config Release --parallel
OUT="build/Wackd_artefacts/Release/VST3/Wackd.vst3"
mkdir -p "$DEST"; rm -rf "$DEST/Wackd.vst3"; cp -R "$OUT" "$DEST/"
xattr -cr "$DEST/Wackd.vst3" 2>/dev/null || true
codesign --force --deep -s - "$DEST/Wackd.vst3" 2>/dev/null || true
echo "Done : Wackd.vst3 installe dans $DEST. Relancez l'analyse des plugins dans le DAW."
