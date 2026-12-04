function _fish_copyutils_copybuffer --description "Copy current command line buffer to clipboard"
    commandline | fish_clipboard_copy
    if command -q notify-send
        notify-send "Copied to clipboard" --icon=dialog-information
    end
end
