#!/usr/bin/env sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
SKILLS_DIR="$SCRIPT_DIR/skills"
PROJECT_MODE=0
TARGETS=""

usage() {
  cat <<'USAGE'
Usage:
  ./install.sh [target ...] [--project]

Targets:
  codex         Install to ~/.agents/skills or ./.agents/skills
  chatgpt       Alias for codex
  claude        Install to ~/.claude/skills or ./.claude/skills
  antigravity   Install to ~/.gemini/config/skills or ./.agents/skills
  deepcode      Install to ~/.agents/skills or ./.deepcode/skills
  all           Install every target. This is the default when no target is given.

Options:
  --project     Install into the current project instead of global user folders
  -h, --help    Show this help
USAGE
}

append_target() {
  if [ -z "$TARGETS" ]; then
    TARGETS="$1"
  else
    TARGETS="$TARGETS $1"
  fi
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
    codex|chatgpt|claude|antigravity|deepcode|all)
      append_target "$1"
      ;;
    *)
      printf 'Unknown target or option: %s\n\n' "$1" >&2
      usage >&2
      exit 1
      ;;
  esac
  shift
done

if [ ! -d "$SKILLS_DIR" ]; then
  printf 'Skills directory not found: %s\n' "$SKILLS_DIR" >&2
  exit 1
fi

if [ -z "$TARGETS" ]; then
  TARGETS="all"
fi

case " $TARGETS " in
  *" all "*)
    TARGETS="codex claude antigravity deepcode"
    ;;
esac

target_dir() {
  target="$1"

  if [ "$PROJECT_MODE" -eq 1 ]; then
    case "$target" in
      codex|chatgpt|antigravity)
        printf '%s\n' "$PWD/.agents/skills"
        ;;
      claude)
        printf '%s\n' "$PWD/.claude/skills"
        ;;
      deepcode)
        printf '%s\n' "$PWD/.deepcode/skills"
        ;;
    esac
    return
  fi

  case "$target" in
    codex|chatgpt|deepcode)
      printf '%s\n' "$HOME/.agents/skills"
      ;;
    claude)
      printf '%s\n' "$HOME/.claude/skills"
      ;;
    antigravity)
      printf '%s\n' "$HOME/.gemini/config/skills"
      ;;
  esac
}

install_to() {
  target="$1"
  destination="$2"

  mkdir -p "$destination"
  cp -R "$SKILLS_DIR/." "$destination/"
  printf 'Installed %s skills to %s\n' "$target" "$destination"
}

INSTALLED_DIRS=""

for target in $TARGETS; do
  destination=$(target_dir "$target")

  case " $INSTALLED_DIRS " in
    *" $destination "*)
      printf 'Skipped %s; already installed to %s\n' "$target" "$destination"
      ;;
    *)
      install_to "$target" "$destination"
      INSTALLED_DIRS="$INSTALLED_DIRS $destination"
      ;;
  esac
done
