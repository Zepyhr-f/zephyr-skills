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

assert_file "$GLOBAL_HOME/.zephyr-prompts/prompts/01-intake.md"
assert_file "$GLOBAL_HOME/.zephyr-prompts/prompts/08-reviewer-finalizer.md"
assert_file "$GLOBAL_HOME/.zephyr-prompts/templates/task.yaml"
assert_file "$GLOBAL_HOME/.zephyr-prompts/templates/.gitignore"
assert_file "$GLOBAL_HOME/.zephyr-prompts/templates/REQUEST.md"
assert_file "$GLOBAL_HOME/.zephyr-prompts/templates/STATE.md"
assert_file "$GLOBAL_HOME/.zephyr-prompts/templates/SPEC.md"
assert_file "$GLOBAL_HOME/.zephyr-prompts/templates/ROUTING.md"
assert_file "$GLOBAL_HOME/.zephyr-prompts/templates/CHANGE_REQUESTS.md"
assert_file "$GLOBAL_HOME/.zephyr-prompts/templates/DECISIONS.md"
assert_file "$GLOBAL_HOME/.zephyr-prompts/templates/ARTIFACTS.md"
assert_file "$GLOBAL_HOME/.zephyr-prompts/templates/REVISION_LOG.md"
assert_file "$GLOBAL_HOME/.zephyr-prompts/templates/FINAL_HANDOFF.md"
assert_file "$GLOBAL_HOME/.zephyr-prompts/templates/tasks/TASK.md"
assert_file "$GLOBAL_HOME/.zephyr-prompts/templates/tests/TASK.md"
assert_file "$GLOBAL_HOME/.zephyr-prompts/templates/implementation/IMPLEMENTATION_LOG.md"
assert_file "$GLOBAL_HOME/.zephyr-prompts/templates/implementation/TASK.md"
assert_file "$GLOBAL_HOME/.zephyr-prompts/templates/verification/TASK.md"
assert_file "$GLOBAL_HOME/.zephyr-prompts/templates/artifacts/.gitkeep"
assert_file "$GLOBAL_HOME/.zephyr-prompts/docs/protocol.md"
assert_no_file "$GLOBAL_PROJECT/.zephyr-prompts/prompts/01-intake.md"

PROJECT_HOME="$TMP_DIR/home-project"
PROJECT_DIR="$TMP_DIR/project-mode"
mkdir -p "$PROJECT_HOME" "$PROJECT_DIR"

run_in_project "$PROJECT_HOME" "$PROJECT_DIR" --project

assert_file "$PROJECT_DIR/.zephyr-prompts/prompts/04-task-decomposer.md"
assert_file "$PROJECT_DIR/.zephyr-prompts/templates/TASKS.md"
assert_file "$PROJECT_DIR/.zephyr-prompts/templates/.gitignore"
assert_file "$PROJECT_DIR/.zephyr-prompts/templates/tasks/TASK.md"
assert_no_file "$PROJECT_HOME/.zephyr-prompts/prompts/04-task-decomposer.md"

BAD_HOME="$TMP_DIR/home-bad"
BAD_PROJECT="$TMP_DIR/project-bad"
mkdir -p "$BAD_HOME" "$BAD_PROJECT"

if run_in_project "$BAD_HOME" "$BAD_PROJECT" unknown >/dev/null 2>&1; then
  fail "unknown option should fail"
fi

printf 'install.sh tests passed\n'
