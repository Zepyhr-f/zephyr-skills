#!/usr/bin/env sh
set -eu

ROOT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
INSTALL_SH="$ROOT_DIR/install.sh"
TMP_DIR=$(mktemp -d)

cleanup() {
  rm -rf "$TMP_DIR"
}
trap cleanup EXIT INT TERM

fail() {
  printf 'FAIL: %s\n' "$1" >&2
  exit 1
}

assert_file() {
  [ -f "$1" ] || fail "expected file: $1"
}

assert_no_file() {
  [ ! -e "$1" ] || fail "expected no file: $1"
}

run_in_project() {
  test_home="$1"
  test_project="$2"
  shift 2
  (
    cd "$test_project"
    HOME="$test_home" "$INSTALL_SH" "$@"
  )
}

GLOBAL_HOME="$TMP_DIR/home-global"
GLOBAL_PROJECT="$TMP_DIR/project-global"
mkdir -p "$GLOBAL_HOME" "$GLOBAL_PROJECT"

run_in_project "$GLOBAL_HOME" "$GLOBAL_PROJECT"

assert_file "$GLOBAL_HOME/.agents/skills/requirement-normalizer/SKILL.md"
assert_file "$GLOBAL_HOME/.claude/skills/code-reviewer/SKILL.md"
assert_file "$GLOBAL_HOME/.gemini/config/skills/test-designer/SKILL.md"
assert_no_file "$GLOBAL_PROJECT/.agents/skills/requirement-normalizer/SKILL.md"

CLAUDE_HOME="$TMP_DIR/home-claude"
CLAUDE_PROJECT="$TMP_DIR/project-claude"
mkdir -p "$CLAUDE_HOME" "$CLAUDE_PROJECT"

run_in_project "$CLAUDE_HOME" "$CLAUDE_PROJECT" claude

assert_file "$CLAUDE_HOME/.claude/skills/verification/SKILL.md"
assert_no_file "$CLAUDE_HOME/.agents/skills/verification/SKILL.md"
assert_no_file "$CLAUDE_HOME/.gemini/config/skills/verification/SKILL.md"

PROJECT_HOME="$TMP_DIR/home-project"
PROJECT_DIR="$TMP_DIR/project-mode"
mkdir -p "$PROJECT_HOME" "$PROJECT_DIR"

run_in_project "$PROJECT_HOME" "$PROJECT_DIR" --project

assert_file "$PROJECT_DIR/.agents/skills/task-decomposer/SKILL.md"
assert_file "$PROJECT_DIR/.claude/skills/task-decomposer/SKILL.md"
assert_file "$PROJECT_DIR/.deepcode/skills/task-decomposer/SKILL.md"
assert_no_file "$PROJECT_HOME/.agents/skills/task-decomposer/SKILL.md"

BAD_HOME="$TMP_DIR/home-bad"
BAD_PROJECT="$TMP_DIR/project-bad"
mkdir -p "$BAD_HOME" "$BAD_PROJECT"

if run_in_project "$BAD_HOME" "$BAD_PROJECT" unknown >/dev/null 2>&1; then
  fail "unknown target should fail"
fi

printf 'install.sh tests passed\n'
