function _fish_copyutils_copyfile --argument-names "path" --description "Copy file contents to clipboard" 
    argparse --min-args 1 --max-args 1 -- $argv
    or return

    if test ! -f "$argv[1]"
        echo "file $argv[1] not found"
        return 1
    end

    set -l cat_bin (command -v cat)
    $cat_bin $argv[1] | fish_clipboard_copy
end
