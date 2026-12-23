#!/usr/bin/bash
#
# Symlinks every tracked dotfile in this repo to $HOME at the matching
# relative path.
#
# Usage:
#   ./install.sh            run for real
#   ./install.sh --dry-run  show what would happen without touching anything
#   ./install.sh -n         same as --dry-run

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${HOME}"
TIMESTAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP_DIR="${HOME}/.dotfiles-backup/${TIMESTAMP}"
DRY_RUN=false

case "${1:-}" in
  --dry-run|-n) DRY_RUN=true ;;
esac

# Paths relative to the repo root that should never be linked into $HOME.
EXCLUDE_PATTERNS=(
  ".git"
  ".gitignore"
  "README.md"
  "install.sh"
)

any_backed_up=false

is_excluded() {
  local rel="$1" pattern
  for pattern in "${EXCLUDE_PATTERNS[@]}"; do
    if [[ "$rel" == "$pattern" || "$rel" == "$pattern"/* ]]; then
      return 0
    fi
  done
  return 1
}

link_file() {
  local rel="$1"
  local src="$REPO_DIR/$rel"
  local dest="$TARGET_DIR/$rel"
  local dest_dir
  dest_dir="$(dirname "$dest")"

  if [[ -L "$dest" ]]; then
    if [[ "$(readlink -f "$dest")" == "$(readlink -f "$src")" ]]; then
      echo "ok       $rel"
      return
    fi
    echo "relink   $rel (was -> $(readlink "$dest"))"
  elif [[ -e "$dest" ]]; then
    if diff -q "$dest" "$src" >/dev/null 2>&1; then
      echo "replace  $rel (identical content, no backup needed)"
      $DRY_RUN || rm -f "$dest"
    else
      echo "backup   $rel (differs from repo -> ${BACKUP_DIR#"$HOME"/}/$rel)"
      if ! $DRY_RUN; then
        mkdir -p "$BACKUP_DIR/$(dirname "$rel")"
        mv "$dest" "$BACKUP_DIR/$rel"
      fi
      any_backed_up=true
    fi
  fi

  echo "link     $rel"
  if ! $DRY_RUN; then
    mkdir -p "$dest_dir"
    ln -sfn "$src" "$dest"
  fi
}

cd "$REPO_DIR"
while IFS= read -r -d '' file; do
  rel="${file#./}"
  is_excluded "$rel" && continue
  link_file "$rel"
done < <(find . -type f -print0 | sort -z)

echo
if $DRY_RUN; then
  echo "Dry run complete. No changes were made."
elif $any_backed_up; then
  echo "Some existing files differed from the repo and were backed up to:"
  echo "  $BACKUP_DIR"
  echo "Review them, pull anything machine-specific into this branch, then commit."
else
  echo "Done. Everything is linked."
fi
