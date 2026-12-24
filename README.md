![fish-copyutils logo](./assets/logo.png)

# fish-copyutils

Developed on [Tangled](https://tangled.org/given.tngl.sh/fish-copyutils). The [GitHub repository](https://github.com/givensuman/fish-copyutils) is a mirror.

## Installation

Install with [fisher](https://github.com/jorgebucaran/fisher):

```fish
fisher install givensuman/fish-copyutils
```

## Usage

### `copybuffer`

Press `ctrl+o` to copy the command you are typing.

### `copyfile`

Copy the contents of a file.

```fish
copyfile hello_world.txt
```

### `pastefile`

Write the clipboard to a new file. An existing file is not overwritten.

```fish
pastefile hello_world.txt
```

### `copypath`

Copy the absolute path of a file or directory. The default is the current directory.

```fish
copypath /foo/bar
cd /foo/bar; and copypath # copies the same path
```

### `copy` and `paste`

Aliases for `fish_clipboard_copy` and `fish_clipboard_paste`. They exist only in interactive shells, so scripts keep the system `paste` command.

## Configuration

| Variable | Description | Default |
| --- | --- | --- |
| `copybuffer_keybind` | Key that runs `copybuffer`. Set it before the plugin loads | `\co` (`ctrl+o`) |

## Requirements

Requires a clipboard tool that [`fish_clipboard_copy`](https://fishshell.com/docs/current/cmds/fish_clipboard_copy.html) supports, such as `pbcopy`, `wl-copy`, `xsel`, `xclip`, or `clip.exe`.

## Acknowledgement

This was a port of the [Oh My Zsh](https://github.com/ohmyzsh/ohmyzsh) plugins [copybuffer](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/copybuffer), [copyfile](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/copyfile), and [copypath](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/copypath), plus some extras.

## License

[MIT](./LICENSE)
