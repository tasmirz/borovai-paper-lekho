#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: ./install.sh [--project DIR] [--update] [--dry-run] HOST

HOST is codex, claude, antigravity, opencode, or all.

  --project DIR   Install in an existing project instead of your user directory.
  --update        Back up and replace a different existing installation.
  --dry-run       Print the destinations without writing files.
  -h, --help      Show this help.
EOF
}

fail() {
  printf 'install.sh: %s\n' "$*" >&2
  exit 1
}

install_skill() (
  destination=$1
  if [[ $dry_run == true ]]; then
    printf 'Target %s\n' "$destination"
    return
  fi

  parent=${destination%/*}
  mkdir -p -- "$parent"
  lock="$parent/.$skill.install"
  mkdir -- "$lock" || fail "Cannot lock $destination"
  backup_dir=
  cleanup() {
    if [[ -n $backup_dir ]]; then
      if [[ ! -e $backup_dir/$skill && ! -L $backup_dir/$skill ]]; then
        rmdir -- "$backup_dir"
      elif [[ ! -e $destination && ! -L $destination ]]; then
        mv -- "$backup_dir/$skill" "$destination" && rmdir -- "$backup_dir" ||
          printf 'Recover the previous installation from %s\n' "$backup_dir" >&2
      fi
    fi
    rm -rf -- "$lock"
  }
  trap cleanup EXIT
  trap 'exit 130' INT
  trap 'exit 143' TERM

  if [[ $source_dir -ef $destination ]] || {
    [[ -d $destination && ! -L $destination ]] && diff -qr -- "$source_dir" "$destination" >/dev/null
  }; then
    printf 'Already installed at %s\n' "$destination"
    return
  fi

  if [[ ( -e $destination || -L $destination ) && $update == false ]]; then
    fail "A different installation exists at $destination. Use --update to back it up and replace it."
  fi

  cp -R -- "$source_dir" "$lock/$skill"
  if [[ -e $destination || -L $destination ]]; then
    backup_dir=$(mktemp -d "$parent/.$skill.backup.XXXXXXXX")
    mv -- "$destination" "$backup_dir/$skill"
  fi
  mv -- "$lock/$skill" "$destination"
  printf 'Installed at %s\n' "$destination"
  if [[ -n $backup_dir ]]; then
    printf 'Previous installation saved at %s\n' "$backup_dir/$skill"
  fi
)

skill=paper-writing-101
project=
host=
update=false
dry_run=false

if [[ $# -eq 0 ]]; then
  usage
  exit 0
fi

while [[ $# -gt 0 ]]; do
  case $1 in
    --project)
      [[ -n ${2-} && $2 != -* ]] || fail "--project requires a directory"
      project=$2
      shift
      ;;
    --update) update=true ;;
    --dry-run) dry_run=true ;;
    -h|--help) usage; exit 0 ;;
    codex|claude|antigravity|opencode|all)
      [[ -z $host ]] || fail "Choose one host or use all"
      host=$1
      ;;
    *) fail "Unknown argument: $1. See --help." ;;
  esac
  shift
done

[[ -n $host ]] || fail "Choose a host. See --help."
script_dir=$(cd -P -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
source_dir="$script_dir/.agents/skills/$skill"
[[ -f $source_dir/SKILL.md ]] || fail "Skill source is missing at $source_dir"

if [[ -n $project ]]; then
  [[ -d $project ]] || fail "Project directory does not exist: $project"
  project=$(cd -P -- "$project" && pwd)
  codex_dir="$project/.agents/skills"
  antigravity_dir=$codex_dir
  claude_dir="$project/.claude/skills"
  opencode_dir="$project/.opencode/skills"
else
  user_home=${HOME:?Set HOME or use --project}
  codex_dir="$user_home/.agents/skills"
  antigravity_dir="$user_home/.gemini/config/skills"
  claude_dir="${CLAUDE_CONFIG_DIR:-$user_home/.claude}/skills"
  opencode_dir="${OPENCODE_CONFIG_DIR:-${XDG_CONFIG_HOME:-$user_home/.config}/opencode}/skills"
fi

case $host in
  codex) install_skill "$codex_dir/$skill" ;;
  claude) install_skill "$claude_dir/$skill" ;;
  antigravity) install_skill "$antigravity_dir/$skill" ;;
  opencode) install_skill "$opencode_dir/$skill" ;;
  all)
    install_skill "$codex_dir/$skill"
    if [[ $antigravity_dir != "$codex_dir" ]]; then
      install_skill "$antigravity_dir/$skill"
    fi
    install_skill "$claude_dir/$skill"
    install_skill "$opencode_dir/$skill"
    ;;
esac
