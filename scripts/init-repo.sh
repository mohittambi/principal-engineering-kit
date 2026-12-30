#!/usr/bin/env bash
#
# Install the Principal Engineering Kit into a repository.
# Copies AGENTS.md, rules/, skills/, agents/, .github/, and docs/.
# Existing files are preserved unless --force is passed.

set -euo pipefail

usage() {
  cat <<'EOF'
Usage: init-repo.sh [options] <target-directory>

Copy AGENTS.md and the rules/, skills/, agents/, .github/, and docs/ files
into the target directory.
Create the target directory if it does not exist.

Options:
  -f, --force     Overwrite existing files that differ from the kit.
  -n, --dry-run   Show what would happen without changing any files.
  -h, --help      Show this help.
  --              End options; treat the remaining argument as the target.

Examples:
  scripts/init-repo.sh ../my-service
  scripts/init-repo.sh --dry-run --force ../existing-service
  scripts/init-repo.sh --force ../existing-service
EOF
}

fail() {
  printf 'Error: %s\n' "$*" >&2
  exit 1
}

set_target() {
  [[ "$has_target" == false ]] || fail "Expected exactly one target directory."
  [[ -n "$1" ]] || fail "Target directory cannot be empty."
  target_arg="$1"
  has_target=true
}

force=false
dry_run=false
target_arg=""
has_target=false

while (( $# > 0 )); do
  case "$1" in
    -f|--force) force=true; shift ;;
    -n|--dry-run) dry_run=true; shift ;;
    -h|--help) usage; exit 0 ;;
    --)
      shift
      (( $# == 1 )) || fail "Expected exactly one target directory after --."
      set_target "$1"
      break
      ;;
    -*) fail "Unknown option: $1. Run with --help for usage." ;;
    *) set_target "$1"; shift ;;
  esac
done

if [[ "$has_target" == false ]]; then
  usage >&2
  exit 1
fi

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
kit_dir="$(cd "$script_dir/.." && pwd -P)"

distributions=(rules skills agents .github docs)

# Resolve existing and new targets to absolute paths without creating anything
# when the user requests a dry run.
resolve_target() {
  local candidate="$1"
  local suffix=""
  local base
  local resolved

  while [[ "$candidate" != "/" && "$candidate" == */ ]]; do
    candidate="${candidate%/}"
  done

  if [[ -e "$candidate" || -L "$candidate" ]]; then
    [[ -d "$candidate" ]] || fail "Target exists and is not a directory: $candidate"
    (cd "$candidate" && pwd -P)
    return
  fi

  while [[ ! -e "$candidate" && ! -L "$candidate" ]]; do
    base="$(basename -- "$candidate")" || fail "Cannot resolve target directory: $1"
    if [[ "$base" == "." || "$base" == ".." ]]; then
      fail "A nonexistent target cannot end with '.' or '..': $1"
    fi
    suffix="/$base$suffix"
    candidate="$(dirname -- "$candidate")" || fail "Cannot resolve target directory: $1"
  done

  [[ -d "$candidate" ]] || fail "Parent path is not a directory: $candidate"
  resolved="$(cd "$candidate" && pwd -P)"
  if [[ "$resolved" == "/" ]]; then
    printf '%s\n' "$suffix"
  else
    printf '%s%s\n' "$resolved" "$suffix"
  fi
}

target_dir="$(resolve_target "$target_arg")"

[[ "$target_dir" != "$kit_dir" ]] || fail "Target is the kit itself. Choose a different repository."

relative_files=()

entry_file="$kit_dir/AGENTS.md"
[[ -f "$entry_file" && ! -L "$entry_file" ]] || fail "Kit entry point is missing or is not a regular file: $entry_file"
relative_files+=(AGENTS.md)

for distribution in "${distributions[@]}"; do
  [[ -d "$kit_dir/$distribution" ]] || fail "Kit directory is missing: $kit_dir/$distribution"

  case "$target_dir/" in
    "$kit_dir/$distribution/"*) fail "Target cannot be inside the kit's $distribution directory." ;;
  esac

  unsupported="$(find "$kit_dir/$distribution" ! -type f ! -type d -print)"
  [[ -z "$unsupported" ]] || fail "Kit contains unsupported files or symbolic links: $unsupported"

  while IFS= read -r -d '' source_file; do
    relative_files+=("${source_file#"$kit_dir"/}")
  done < <(find "$kit_dir/$distribution" -type f -print0 | LC_ALL=C sort -z)
done

(( ${#relative_files[@]} > 0 )) || fail "No files found to copy."

# Refuse symbolic links below the target root, even with --force, because they
# could redirect writes outside the target repository.
check_destination() {
  local relative_path="$1"
  local current_path="$target_dir"
  local remaining="$relative_path"
  local component
  local destination="$target_dir/$relative_path"

  while [[ "$remaining" == */* ]]; do
    component="${remaining%%/*}"
    remaining="${remaining#*/}"
    current_path="$current_path/$component"

    [[ ! -L "$current_path" ]] || fail "Refusing to follow symbolic link: $current_path"
    if [[ -e "$current_path" && ! -d "$current_path" ]]; then
      fail "Expected a directory but found another file: $current_path"
    fi
  done

  [[ ! -L "$destination" ]] || fail "Refusing to follow symbolic link: $destination"
  if [[ -e "$destination" && ! -f "$destination" ]]; then
    fail "Expected a regular file but found another type: $destination"
  fi
}

# Validate all destinations before writing so a conflicting path cannot leave a
# partially installed repository.
for relative_path in "${relative_files[@]}"; do
  check_destination "$relative_path"
done

created_count=0
overwritten_count=0
skipped_count=0
unchanged_count=0

if [[ "$dry_run" == true ]]; then
  printf 'Dry run: installing into %s\n' "$target_dir"
else
  mkdir -p "$target_dir"
  printf 'Installing into %s\n' "$target_dir"
fi

for relative_path in "${relative_files[@]}"; do
  source_file="$kit_dir/$relative_path"
  destination="$target_dir/$relative_path"

  if [[ -f "$destination" ]]; then
    if cmp -s "$source_file" "$destination"; then
      printf 'unchanged  %s\n' "$relative_path"
      unchanged_count=$((unchanged_count + 1))
    elif [[ "$force" == false ]]; then
      printf 'skip       %s (exists; use --force to overwrite)\n' "$relative_path"
      skipped_count=$((skipped_count + 1))
    else
      printf 'overwrite  %s\n' "$relative_path"
      if [[ "$dry_run" == false ]]; then
        cp "$source_file" "$destination"
      fi
      overwritten_count=$((overwritten_count + 1))
    fi
  else
    printf 'create     %s\n' "$relative_path"
    if [[ "$dry_run" == false ]]; then
      mkdir -p "$(dirname "$destination")"
      # noclobber prevents overwriting a file created after the earlier check.
      (set -C; cat "$source_file" > "$destination")
      if [[ -x "$source_file" ]]; then
        chmod 755 "$destination"
      else
        chmod 644 "$destination"
      fi
    fi
    created_count=$((created_count + 1))
  fi
done

printf '\nSummary: %d created, %d overwritten, %d skipped, %d unchanged.\n' \
  "$created_count" "$overwritten_count" "$skipped_count" "$unchanged_count"

if [[ "$dry_run" == false ]]; then
  printf 'Next: review git status. For a new project, follow skills/repo-bootstrap/SKILL.md.\n'
fi
