set -g root (path resolve (status dirname)/..)
set -g tmp (mktemp -d)
set -gx TERM xterm
mkdir -p $tmp/bin $tmp/home $tmp/work

set -gx PATH $tmp/bin $PATH

# Run a script in a fresh interactive shell that has loaded the plugin
function run
    env HOME=$tmp/home root=$root tmp=$tmp fish --no-config --interactive -c "
        set -p fish_function_path \$root/functions
        cd \$tmp/work
        source \$root/conf.d/fish-copyutils.fish
        $argv" 2>&1
end


@test "an update event leaves the plugin loaded" "$(run 'emit fish-copyutils_update; functions -q pastefile; and echo yes')" = yes
@test "pastefile writes the clipboard to a file" "$(run 'function fish_clipboard_paste; echo pasted; end; pastefile new.txt; cat new.txt')" = pasted
@test "uninstall erases the key that was bound" "$(run 'set -g copybuffer_keybind \cx; emit fish-copyutils_uninstall; bind | string match -q "*copybuffer*"; or echo unbound')" = unbound
@test "completions are named after the commands" -f $root/completions/copyfile.fish -a -f $root/completions/copypath.fish

@test "uninstall removes what the plugin defined" "$(run 'emit fish-copyutils_uninstall; for f in copyfile pastefile copypath copy paste; functions -q $f; and echo $f; end' | string join ' ')" = ""
@test "non-interactive shells keep the system paste" "$(env HOME=$tmp/home fish --no-config -c "source $root/conf.d/fish-copyutils.fish; functions -q paste; or echo untouched")" = untouched

command rm -rf -- $tmp
