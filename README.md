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

## claude accounts

Two Claude accounts run side by side. Work is the default everywhere;
personal is separate:

| | work | personal |
|---|---|---|
| terminal | `claude` | `claude-personal` |
| desktop | Claude.app | `~/Applications/Claude Personal.app` |
| VS Code | Default profile | Personal profile |
| Claude Code config | `~/.claude` | `~/.claude-personal` |

`claude` is always work, also inside `~/Workspace/personal`.

Terminal and desktop come from
[claude-multiprofile](https://github.com/jmdarre-v/claude-multiprofile)
(unofficial). It manages the `claude-personal` alias block in
`zsh/zshrc.symlink`; don't edit that block by hand.

On a new machine:

1. Install the tool (pinned: read the changelog before upgrading) and create
   the profile:

   ```sh
   npm install -g --ignore-scripts claude-multiprofile
   claude-multiprofile add
   ```

   Name it `personal`, choose both Desktop and Code, and use
   `~/.claude-personal`. If `secrets-restore` already created that folder,
   accept using it.
2. Open Claude Personal and sign in with "Continue with email". Type the code;
   don't click the link, it can open the work app.
3. Run `claude-personal`, then `/login`. If the browser is signed in to the work
   account, use a private window.
4. In VS Code, create a profile named `Personal`, copied from Default. Add this
   to its user settings (it is ignored in a repo's `.vscode/settings.json`),
   with the full path:

   ```json
   "claudeCode.environmentVariables": [
     { "name": "CLAUDE_CONFIG_DIR", "value": "/Users/<user>/.claude-personal" }
   ]
   ```

5. Open each personal repo once with the profile. VS Code remembers it:

   ```sh
   code ~/Workspace/personal/<repo> --profile Personal
   ```

To check, run `/status` in Claude: it shows the account's email.

- Personal opened on the work account (after a restart, for example): click the
  Claude Personal launcher and choose "Quit and Reopen".
- `dot` rebuilds the Dock, so a pinned Claude Personal launcher is removed.
- Global npm packages belong to one Node version. After changing it with fnm,
  install claude-multiprofile again.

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

`dot -e` opens the dotfiles in VS Code.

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
