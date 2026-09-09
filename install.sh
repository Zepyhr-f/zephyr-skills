#!/usr/bin/env sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
PROMPTS_DIR="$SCRIPT_DIR/prompts"
TEMPLATES_DIR="$SCRIPT_DIR/templates"
DOCS_DIR="$SCRIPT_DIR/docs"
PROJECT_MODE=0

usage() {
  cat <<'USAGE'
Usage:
  ./install.sh [--project]

Installs the Zephyr prompt protocol:
  prompts/
  templates/
  docs/

Options:
  --project     Install into ./.zephyr-prompts instead of ~/.zephyr-prompts
  -h, --help    Show this help
USAGE
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --project)
      PROJECT_MODE=1
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      printf 'Unknown option: %s\n\n' "$1" >&2
      usage >&2
      exit 1
      ;;
  esac
  shift
done

if [ ! -d "$PROMPTS_DIR" ]; then
  printf 'Prompts directory not found: %s\n' "$PROMPTS_DIR" >&2
  exit 1
fi

if [ ! -d "$TEMPLATES_DIR" ]; then
  printf 'Templates directory not found: %s\n' "$TEMPLATES_DIR" >&2
  exit 1
fi

if [ "$PROJECT_MODE" -eq 1 ]; then
  DESTINATION="$PWD/.zephyr-prompts"
else
  DESTINATION="$HOME/.zephyr-prompts"
fi

mkdir -p "$DESTINATION"
cp -R "$PROMPTS_DIR" "$DESTINATION/"
cp -R "$TEMPLATES_DIR" "$DESTINATION/"

if [ -d "$DOCS_DIR" ]; then
  cp -R "$DOCS_DIR" "$DESTINATION/"
fi

printf 'Installed Zephyr prompt protocol to %s\n' "$DESTINATION"
