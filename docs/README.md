# Documentation
Per-module documentation. See the [main README](/README.md) for installation.

## Core
| Module         | Description                                  |
| -------------- | -------------------------------------------- |
| autostart      | Run functions on startup                     |
| dependencies   | Dependency checks                            |
| encryption     | `gpg` helpers                                |
| files          | `open`, `first`, `last`, `stripn`            |
| [git](git.md)  | `g` shorthands, worktree-first workflow      |
| history        | History settings, `ih` (`C-x h`) to rerun    |
| input          | Prompt helpers                               |
| jobs           | `fgi`, `bgi`                                 |
| navigation     | `eza`, `mkcd`, `lsd`, `stree`, `pwx`, zoxide |
| ssh            | Shared `ssh-agent`                           |

## Extra
| Module                              | Description                        |
| ----------------------------------- | ---------------------------------- |
| calc                                | `qc`: `bc` calculator              |
| date                                | `cal` via `ncal`                   |
| documents                           | `pdfc`: compress PDFs              |
| editor                              | `e`: `nvim` with `sudo` when needed |
| languages/python                    | `pyenv`: venv setup                |
| [media-pipeline](media-pipeline.md) | ffmpeg through pipes               |
| music                               | `dlmp3`                            |
| progress                            | Progress bar helper                |
| system/battery                      | `batinfo`                          |
| system/process                      | `ka`, `pk`                         |
| tmux                                | tmux autostart                     |
| user-scripts                        | Extra `PATH` entries               |
| videos                              | `dlvid`, `whatsappify`, `extract-frames` |

## Opt-in
| Module       | Description             |
| ------------ | ----------------------- |
| checkwinsize | `shopt -s checkwinsize` |
| no-bell      | Disable the bell        |
| no-freeze    | Disable `C-s` freezing  |
| prompt       | Two-sided prompt        |
