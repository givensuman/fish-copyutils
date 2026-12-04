alias copyfile _fish_copyutils_copyfile
alias pastefile _fish_copyutils_pastefile
alias copypath _fish_copyutils_copypath

function _fish_copyutils_uninstall --on-event fish-copyutils_uninstall
    functions --erase copyfile pastefile copypath copy paste
    # Erase the key that was bound, even if copybuffer_keybind has changed since
    if set -q _fish_copyutils_bound_key
        bind --erase $_fish_copyutils_bound_key
        set --erase --global _fish_copyutils_bound_key
    end
end

# Only change the behavior of interactive shells; scripts keep the system paste
status is-interactive; or return
test "$TERM" = dumb; and return

alias copy fish_clipboard_copy
alias paste fish_clipboard_paste

# Bind copybuffer to $copybuffer_keybind, or ctrl+o
set --global _fish_copyutils_bound_key \co
if set -q copybuffer_keybind
    set --global _fish_copyutils_bound_key $copybuffer_keybind
end
bind $_fish_copyutils_bound_key _fish_copyutils_copybuffer
