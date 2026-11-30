# Custom Modular Shell Configuration
![Shell Startup](/assets/showcase.png)

## How it works
This configuration uses the concept of modules to dynamically load components 
that I use in my daily life, whilst checking for dependencies and having 
support for autostarting custom functions automatically.

This allows me to reuse core functions when needed, whilst also keeping the
flexibility to add or remove modules as I like.

## Documentation
Module documentation lives in [`docs/`](/docs/README.md).

## Creating your own modules
You can add your own custom modules by creating a `.sh` file (POSIX syntax is 
strongly recommended) and following these rules:
 1. Custom internal shell functions must start with an underscore (`_`);
 2. Custom internal shell functions must not be called on the file
    > As in top level commands, since these will be executed when sourced 
    > which is **NOT ALLOWED** for this configuration schema
 3. Custom user-facing commands must not start with an underscore
 4. Declare command dependencies with `_dependency_add "command"`
 5. Add autostart functions with `_autostart_add "function"`
    > These are the functions you define, and not commands - since spaces 
    > **will** break the configuration.

## Installation
Add this to your `~/.bashrc` (it clones the repository on first run):
```bash
[[ $- != *i* ]] && return
export KSCFG_DIR="${HOME}/.local/share/kenielf/shell"
[ -d "${KSCFG_DIR}" ] || git clone -q --depth 1 -b bootstrap https://github.com/kenielf/shell "${KSCFG_DIR}"
. "${KSCFG_DIR}/config/init" && kscfg setup "extra/*"
```
> [!NOTE]
> `KSCFG_DEBUG=1` enables debug messages, `KSCFG_BINDINGS=0` disables
> keybindings and `KSCFG_SHELL_OPTIONS=0` disables the shell options set in
> `core/history` (`histappend`, `checkwinsize`, no bell, no C-s freezing);
> export them before sourcing `config/init`.

## License
This project is [MIT licensed](/LICENSE) and forking is **strongly** encouraged.
