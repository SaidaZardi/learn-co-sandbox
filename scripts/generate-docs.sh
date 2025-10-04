#!/usr/bin/env bash
set -euo pipefail

# Generic docs generation orchestrator.
# Detects language by presence of files/tooling and runs best-effort generators.

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
DOCS_DIR="$ROOT_DIR/docs/api"
mkdir -p "$DOCS_DIR"

if [ -f "$ROOT_DIR/package.json" ]; then
  if npx --yes typedoc --version >/dev/null 2>&1; then
    echo "Running TypeDoc..."
    npx --yes typedoc --plugin typedoc-plugin-markdown --out "$DOCS_DIR" "$ROOT_DIR/src" || true
  elif npx --yes jsdoc --version >/dev/null 2>&1; then
    echo "Running JSDoc..."
    npx --yes jsdoc -c "$ROOT_DIR/jsdoc.json" || true
  fi
fi

if compgen -G "$ROOT_DIR/**/*.py" >/dev/null; then
  if command -v sphinx-apidoc >/dev/null 2>&1; then
    echo "Running Sphinx apidoc..."
    sphinx-apidoc -o "$DOCS_DIR" "$ROOT_DIR/src" || true
  elif command -v mkdocs >/dev/null 2>&1; then
    echo "mkdocs detected; ensure mkdocstrings configured in mkdocs.yml"
  fi
fi

if [ -f "$ROOT_DIR/go.mod" ]; then
  if command -v gomarkdoc >/dev/null 2>&1; then
    echo "Running gomarkdoc..."
    gomarkdoc --output "$DOCS_DIR/{{.Path | replace \"/\" \"_\"}}.md" ./... || true
  fi
fi

echo "Docs generation attempt complete. Check $DOCS_DIR."
