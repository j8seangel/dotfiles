# j8seangel dotfiles

zsh dotfiles for macOS

## install

```sh
git clone https://github.com/j8seangel/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
script/bootstrap
```

`script/bootstrap`:

1. Asks for your git name and email and writes `git/gitconfig.local.symlink`.
2. Symlinks every `*.symlink` file into `$HOME` (without the extension).
3. Runs `dot` (see below).
4. Imports the Vorssaint settings (see below).

Some apps can't come from Homebrew. Install them by hand from [apps.md](apps.md).

## vorssaint

`vorssaint/settings.plist` holds Vorssaint's settings (no notes, clipboard
history or permissions). `script/bootstrap` imports it. After changing
settings in the app, export them again and commit:

```sh
/Applications/Vorssaint.app/Contents/MacOS/Vorssaint --export-settings ~/.dotfiles/vorssaint/settings.plist
```

## secrets (before formatting)

Secrets aren't in git. `bin/secrets-backup` puts them in one encrypted file:
project `.env` files and other untracked secrets under `~/Workspace`, ssh
keys, gcloud and gh credentials, `~/.localrc`, the zsh
history, Claude Code `settings.json` (every account),
project `.mcp.json` and `.claude/settings.local.json` files, and the files this repo ignores (`npmrc.symlink`,
`git/gitconfig.local.symlink`).

On the old machine:

1. `secrets-backup --list` to check what goes in.
2. `secrets-backup` and choose a strong password. It writes
   `~/secrets-backup-YYYYMMDD.tgz.age`.
3. Copy that file off the machine (USB, Bitwarden attachment). Keep the
   password somewhere else.

On the new machine:

1. Install (see above). `script/bootstrap` installs Homebrew and `age`.
2. `secrets-restore ~/secrets-backup-YYYYMMDD.tgz.age`. Home files (ssh
   keys, credentials, this repo's ignored files) go back now.
3. Clone the projects you need into `~/Workspace`, then run
   `secrets-restore` again: a project file only goes back if its folder
   exists. It's safe to repeat.
4. `script/bootstrap` again to link the restored `*.symlink` files.

The file is encrypted with `age -p` (scrypt key from the password,
authenticated encryption). It is as safe as the password.

## dot

`bin/dot` keeps the machine up to date. Run it from time to time:

1. `git pull` the dotfiles.
2. Strip the `-2` style suffix macOS adds to the hostname (`macos/set-hostname.sh`).
3. Install Homebrew if missing, then `brew update` and `brew upgrade`.
4. Run `script/install`, which runs every `*/install.sh`:
   - `homebrew/install.sh`: installs everything in `homebrew/Brewfile`.
   - `node/install.sh`: installs the latest LTS Node with fnm when there is no default.
   - `ai/install.sh`: installs Claude Code, its plugins and the caveman CLI.
5. Apply macOS defaults (`macos/set-defaults.sh`), including the Dock items
   (set with `dockutil`). The Dock is rebuilt on every run.

`dot -e` opens the dotfiles in `$EDITOR`.

## topics

Everything is grouped by topic (`git/`, `node/`, `zsh/`, ...). To add a topic,
create a directory and put files in it. These names are special:

- **bin/**: added to `$PATH`.
- **topic/\*.zsh**: loaded into the shell.
- **topic/path.zsh**: loaded first. Sets up `$PATH` and similar.
- **topic/completion.zsh**: loaded last, after `compinit`. Sets up completion.
- **topic/install.sh**: run by `script/install`. The `.sh` extension keeps it
  out of the shell.
- **topic/\*.symlink**: symlinked into `$HOME` by `script/bootstrap`.
- **config/path/\*.symlink**: symlinked into `~/.config/path/` by
  `script/bootstrap` (e.g. `config/husky/init.sh.symlink` →
  `~/.config/husky/init.sh`).
- **functions/**: zsh functions and completions.

## local settings

Keep secrets and machine-specific settings out of the repo:

- `~/.localrc`: sourced by `.zshrc` if it exists.
- `git/gitconfig.local.symlink`: git name, email and credential helper.
  Created by `script/bootstrap` and ignored by git.
- `npmrc.symlink`: npm tokens. Copy it from `npmrc.symlink.example` before
  `script/bootstrap`. Ignored by git.

## checks

CI (`.github/workflows/lint.yml`) runs `shellcheck` (errors only) on the shell
scripts and `zsh -n` on the zsh files. Run `zsh-startup` to time shell startup.
