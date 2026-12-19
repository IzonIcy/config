# Keybindings, loaded last so this preset owns the final binding state.
#
# Vi keybindings, matching zsh-vi-mode in the zsh setup. fish ships these
# natively, so there is no plugin to install. Remove this file to go back to
# the default emacs bindings.
#
# On ctrl-r: fzf owns history search. 10-fzf.fish sources the fzf bindings
# before this preset loads, and fish keeps user bindings ahead of preset ones,
# so the vi preset's ctrl-r redo does not take it back.
#
# fish has no configurable maximum history size. Its history file is capped
# internally, so there is nothing to set here to match the zsh HISTSIZE of
# 100000. fzf is the history layer and is where search happens.
if status is-interactive
    fish_vi_key_bindings
end
