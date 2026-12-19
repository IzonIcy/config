# fzf keybindings. `fzf --fish` ships inside the fzf binary and honours the same
# FZF_* variables as the zsh setup, so the tuned previews carry over unchanged.
#
# fzf owns ctrl-r for history search, plus ctrl-t for files and alt-c for
# directories. 90-keybindings.fish loads the vi preset after this file, and fish
# keeps user bindings ahead of preset ones, so the vi preset does not take
# ctrl-r back.

if command -q fzf
    set -gx FZF_DEFAULT_COMMAND "fd --hidden --strip-cwd-prefix --exclude .git"
    set -gx FZF_CTRL_T_COMMAND $FZF_DEFAULT_COMMAND
    set -gx FZF_ALT_C_COMMAND "fd --type=d --hidden --strip-cwd-prefix --exclude .git"
    set -gx FZF_DEFAULT_OPTS "--height 50% --layout=reverse --border"
    set -gx FZF_CTRL_T_OPTS "--preview 'bat --color=always -n --line-range :500 {}'"
    set -gx FZF_ALT_C_OPTS "--preview 'eza --icons=always --tree --color=always {} | head -200'"

    fzf --fish | source
end
