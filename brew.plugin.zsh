# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name: brew
# @brief: Setup for the `brew` package manager.
# @repository: https://github.com/johnstonskj/zsh-brew-plugin
# @version: 0.1.1
# @license: MIT AND Apache-2.0
#

typeset -g HOMEBREW_CMD
typeset -g HOMEBREW_PREFIX

brew_plugin_init() {
    emulate -L zsh

    zplugins_envvar_save brew HOMEBREW_CMD
    zplugins_envvar_save brew HOMEBREW_PREFIX

    if command -v brew > /dev/null 2>&1; then
        HOMEBREW_CMD="$(which brew)"

        eval "$(${HOMEBREW_CMD} shellenv)"
    else
        log_error "homebrew does not seem to be installed, setting safe defaults"
        HOMEBREW_PREFIX="/opt/homebrew"
        HOMEBREW_CMD="${HOMEBREW_PREFIX}/bin/brew"
    fi
}

# @internal
brew_plugin_unload() {
    emulate -L zsh

    zplugins_envvar_restore brew HOMEBREW_CMD
    zplugins_envvar_restore brew HOMEBREW_PREFIX
}
