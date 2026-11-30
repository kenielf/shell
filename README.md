# Custom Modular Shell Configuration
![Shell Startup](/assets/showcase.png)

## Documentation
### How it works
This configuration uses the concept of modules to dynamically load components 
that I use in my daily life, whilst checking for dependencies and having 
support for autostarting custom functions automatically.

This allows me to reuse core functions when needed, whilst also keeping the
flexibility to add or remove modules as I like.

### Options
Set any of these before sourcing `config/init` to change the defaults:
 - `KSCFG_DEBUG=1`: print debug messages
 - `KSCFG_BINDINGS=0`: disable keybindings
 - `KSCFG_SHELL_OPTIONS=0`: don't append to the history file (`histappend`)

### Modules and Opt-ins
Every module is listed with a short description in [`docs/`](/docs/README.md),
and the larger ones have their own page. `core/*` is always loaded; anything
else, including the `opt-in/*` modules, is loaded by passing it to
`kscfg setup`:
```bash
kscfg setup "extra/*" "opt-in/prompt" "opt-in/no-freeze"
```

### Creating your own modules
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
export KSCFG_DIR="${HOME}/.local/share/kenielf/shell"
[ -d "${KSCFG_DIR}" ] || git clone -q --depth 1 https://github.com/kenielf/shell "${KSCFG_DIR}"
. "${KSCFG_DIR}/config/init" && kscfg setup "extra/*"
```
> [!NOTE]
> To uninstall you simply need to remove the bootstrap snippet and the
> directory cloned to `${KSCFG_DIR}`

## License
This project is [MIT licensed](/LICENSE) and forking is **strongly** encouraged.
