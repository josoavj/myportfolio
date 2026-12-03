#!/bin/bash

# Script de mise à jour du web build pour Vercel (Optimisé WASM)
# Usage: ./update-web-release.sh 3.0.0

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$PROJECT_ROOT"

VERSION=${1:-3.0.0}
# Retirer le 'v' initial si présent pour normaliser (ex: v3.0.0 -> 3.0.0)
VERSION=${VERSION#v}
VERSION_DIR="releases/web-v$VERSION"

echo "Préparation de la release Web v$VERSION"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Forcer un nouveau build propre
echo "Lancement du build WASM (suppression API obsolètes + boost performance)..."
flutter clean
flutter build web --release --wasm --base-href "/" --tree-shake-icons \
  --no-web-resources-cdn --web-content-hash

# Restaure les glyphes Font Awesome retirés par le tree-shaking
# (prérequis : pip install fonttools ; PYTHON_BIN=... pour choisir l'interpréteur)
echo "Restauration des glyphes Font Awesome..."
RESTORE_SCRIPT="$SCRIPT_DIR/restore_fa_glyphs.py"
[ -s "$RESTORE_SCRIPT" ] || { echo "Erreur : $RESTORE_SCRIPT est vide ou absent"; exit 1; }
PYTHON_BIN="${PYTHON_BIN:-$HOME/.venv/bin/python}"
[ -x "$PYTHON_BIN" ] || PYTHON_BIN=python3
"$PYTHON_BIN" "$RESTORE_SCRIPT" "$PROJECT_ROOT/build/web"

# Repartir d'un dossier vide : une release régénérée ne doit pas conserver
# les fichiers d'un build précédent.
echo "Création du dossier release: $VERSION_DIR"
rm -rf "$VERSION_DIR"
mkdir -p "$VERSION_DIR"
cp -r build/web/* "$VERSION_DIR/"

# Mettre à jour le symlink pour Vercel
echo "Mise à jour du lien symbolique 'current' → web-v$VERSION"
cd "$PROJECT_ROOT/releases"
rm -f current
ln -sf "web-v$VERSION" current
cd "$PROJECT_ROOT"

# Afficher le résumé
echo ""
echo "Release v$VERSION prête !"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Taille du bundle : $(du -sh $VERSION_DIR | cut -f1)"
echo ""
