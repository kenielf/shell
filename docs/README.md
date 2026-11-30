# Documentation
Per-module documentation. See the [main README](/README.md) for installation
and how modules work.

Modules with their own page are linked; the rest are small enough to be
described here.

## Core
Always loaded.

| Module         | Description                                                            |
| -------------- | ---------------------------------------------------------------------- |
| autostart      | `_kscfg_autostart_add` to run module functions on startup              |
| dependencies   | `_kscfg_dependency_add` and the missing dependency check on setup      |
| encryption     | `_encrypt` / `_decrypt_file` helpers around `gpg`                       |
| files          | `open` (quiet `xdg-open`), `first`/`last` N lines, `stripn`            |
| [git](git.md)  | `g` shorthands, worktree-first cloning and branching                   |
| history        | Unlimited timestamped history, `ih` (`C-x h`) to pick and rerun a command with fzf |
| input          | `_confirm` and other prompt helpers for modules                        |
| jobs           | `fgi` / `bgi` to pick a job with fzf, job count for the prompt         |
| navigation     | `eza` listings, `mkcd`, `lsd`, `stree`, `pwx`, zoxide (`C-f`)          |
| ssh            | Starts a single shared `ssh-agent` on startup                          |

## Extra
Loaded with `kscfg setup "extra/*"` (or individually, e.g. `"extra/tmux"`).

| Module                              | Description                                                   |
| ----------------------------------- | ------------------------------------------------------------- |
| calc                                | `qc`: quick `bc` calculator, one-shot or interactive          |
| date                                | `cal` through `ncal -b` when `cal` is missing                 |
| documents                           | `pdfc`: compress a PDF with ghostscript                       |
| editor                              | `e`: open files in `nvim`, escalating with `sudo` when needed |
| languages/python                    | `pyenv`: create or activate a venv, installing requirements   |
| [media-pipeline](media-pipeline.md) | `mread ... \| mfmt`: chain ffmpeg operations through pipes     |
| music                               | `dlmp3`: download audio as mp3 with `yt-dlp`                  |
| progress                            | `_kscfg_progress`: progress bar helper for modules            |
| system/battery                      | `batinfo [-l]`: battery info from `upower` (`-l` to watch)    |
| system/process                      | `ka` (`killall`), `pk` to pick and kill a process with fzf    |
| tmux                                | Attaches terminals to a shared tmux session, opening a window in the current directory |
| user-scripts                        | Adds `~/.scripts/src`, `~/.local/bin` and `~/.cargo/bin` to `PATH` |
| videos                              | `dlvid`, `whatsappify`, `extract-frames`                      |

## Opt-in
Only loaded when passed to `kscfg setup`, e.g. `kscfg setup "opt-in/prompt"`.

| Module       | Description                                                        |
| ------------ | ------------------------------------------------------------------ |
| checkwinsize | Update `LINES`/`COLUMNS` after each command (bash 5+ does this already) |
| no-bell      | Disable the readline bell                                          |
| no-freeze    | Disable terminal freezing with `C-s`                               |
| prompt       | Two-sided prompt: path, git branch and jobs, git user on the right |
