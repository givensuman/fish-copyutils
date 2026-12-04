function _fish_copyutils_copypath --argument-names "path" --description "Copy path to clipboard"
    argparse --max-args 1 -- $argv
    or return

    switch "$argv"
        case ""
            pwd | fish_clipboard_copy
        case \*
            realpath $argv[1] | fish_clipboard_copy
    end
end
