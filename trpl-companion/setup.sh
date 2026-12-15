#!/usr/bin/env bash
# Setup script for trpl-companion: Typst packages + agent skills.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

# Typst resolves local packages from a platform-specific data directory.
case "$(uname -s)" in
  Darwin) TYPST_PKG_DIR="$HOME/Library/Application Support/typst/packages" ;;
  *)      TYPST_PKG_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/typst/packages" ;;
esac

echo "=== Symlinking Typst packages..."
mkdir -p "$TYPST_PKG_DIR"
ln -sfn "$REPO_DIR/packages" "$TYPST_PKG_DIR/atalariq"
echo "  -> @atalariq/* linked to $TYPST_PKG_DIR/atalariq"

echo "=== Symlinking agent skills..."
mkdir -p "$HOME/.agents/skills"
for skill in typst-lab-report writing research codelab review; do
  ln -sfn "$REPO_DIR/skills/$skill" "$HOME/.agents/skills/$skill"
  echo "  -> $skill linked to $HOME/.agents/skills/$skill"
done

echo ""
echo "Setup complete. Verify with:"
echo "  typst compile packages/lab-report/4.0.0/examples/ppwl.typ"
echo "  typst compile packages/codelab/1.0.0/examples/pppbd-p11.typ"
echo "  ls -la ~/.agents/skills"
