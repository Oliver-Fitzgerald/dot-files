# Oliver Fitzgerald Linux Configuration

Dotfiles for my machines. Files in this repo mirror their final location
under `$HOME` (e.g. `.config/nvim/init.lua` in this repo becomes
`~/.config/nvim/init.lua`).

## Setting up a new machine

1. Clone the repo somewhere outside `$HOME`, e.g.:
   ```bash
   git clone git@github.com:Oliver-Fitzgerald/dot-files.git ~/projects/personal/dot-files
   cd ~/projects/personal/dot-files
   ```
2. Create a branch for this machine, named after the machine:
   ```bash
   git checkout -b machine/<name>   # e.g. machine/work-laptop
   ```
3. Run the install script to symlink everything into `$HOME`:
   ```bash
   ./install.sh --dry-run   # preview what will happen first
   ./install.sh             # apply it
   ```

`install.sh` walks every tracked file in the repo and symlinks it to the
matching path under `$HOME`, creating parent directories as needed.

It never silently overwrites real data:

- If a file already exists at the target and is identical to the repo's
  copy, it's replaced with a symlink (nothing lost).
- If a file already exists and differs, the existing file is moved to
  `~/.dotfiles-backup/<timestamp>/<path>` before the symlink is created.
- Already-correct symlinks are left alone, so the script is safe to
  re-run any time (e.g. after adding new files to the repo).

## Recommended workflow

- Everything you change on a given machine — tweaks, machine-specific
  config, experiments — happens on that machine's branch
  (`machine/<name>`). Commit freely there.
- When a change is generic enough to apply to every machine, merge (or
  cherry-pick) it from the machine branch into `main`, then push `main`
  to the remote:

This keeps `main` as the shared, portable baseline, while each machine's
quirks stay isolated on its own branch.
