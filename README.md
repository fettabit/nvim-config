# My Neovim config

Every shortcut in this setup, grouped by what it's for.

**How to read this**

- `Space ff` means press Space, then `f`, then `f`, one after the other.
- `Ctrl+n` means hold Ctrl and press `n`.
- Capital letters need Shift: `K` is Shift+k.
- Keys work in **normal mode** unless the section says otherwise. Press `jk` or `Esc` to get back to it.
- ⭐ marks keys set up in this config. The rest come with Neovim or a plugin.

**Forgot a key?** Press `Space` (or `g`, `[`, `]`) and wait a moment. A popup lists what you can press next.

## Contents

- [Vim basics](#vim-basics)
- [Finding files and text](#finding-files-and-text)
- [File browser](#file-browser)
- [Code](#code)
- [Errors and warnings](#errors-and-warnings)
- [Suggestions while typing](#suggestions-while-typing)
- [Git](#git)
- [Editing helpers](#editing-helpers)
- [Windows and open files](#windows-and-open-files)
- [Commands](#commands)
- [Where to change things](#where-to-change-things)

## Vim basics

New to Vim? Run `:Tutor` first.

### Modes

| Key | What it does |
|---|---|
| `i` / `a` | Type before / after the cursor (insert mode) |
| `o` / `O` | Start a new line below / above |
| `jk` ⭐ or `Esc` | Back to normal mode (`jk` only works while typing) |
| `v` / `V` / `Ctrl+v` | Select characters / whole lines / a block |

### Moving

| Key | What it does |
|---|---|
| `h` `j` `k` `l` | Left, down, up, right |
| `w` / `b` | Next / previous word |
| `0` / `$` | Start / end of the line |
| `gg` / `G` | Top / bottom of the file |
| `5j` | Down 5 lines (use the relative line numbers) |
| `Ctrl+d` / `Ctrl+u` | Half a page down / up |
| `%` | Jump to the matching bracket |
| `Ctrl+o` / `Ctrl+i` | Go back / forward to where you were |

### Editing, saving and quitting

| Key | What it does |
|---|---|
| `dd` / `yy` | Cut / copy the line |
| `p` / `P` | Paste after / before |
| `x` | Delete one character |
| `ciw` | Replace the word under the cursor |
| `u` / `Ctrl+r` | Undo / redo |
| `.` | Repeat the last change |
| `:w` | Save |
| `:q` / `:q!` | Quit / quit without saving |
| `:wq` | Save and quit |

Copy and paste share the system clipboard. Deleting text also replaces what's on it.

## Finding files and text

| Key | What it does |
|---|---|
| `Space ff` ⭐ | Find a file by name |
| `Space fg` ⭐ | Search for text in all files |
| `Space fb` ⭐ | Switch to a file that's already open |
| `Space fh` ⭐ | Search Neovim's help |

### Inside the search window

| Key | What it does |
|---|---|
| `Ctrl+n` / `Ctrl+p` or arrows | Next / previous result |
| `Enter` | Open |
| `Ctrl+x` / `Ctrl+v` / `Ctrl+t` | Open in a split below / split to the side / new tab |
| `Ctrl+u` / `Ctrl+d` | Scroll the preview up / down |
| `Tab` | Mark several results |
| `Ctrl+q` | Send all results to a list (step through it with `]q` / `[q`) |
| `Ctrl+/` | Show all keys for this window |
| `Ctrl+c`, or `Esc` twice | Close |

### Inside the current file

| Key | What it does |
|---|---|
| `/text` then `Enter` | Search |
| `n` / `N` | Next / previous match |
| `*` | Search for the word under the cursor |
| `Esc` ⭐ | Clear the search highlight |

## File browser

| Key | What it does |
|---|---|
| `-` ⭐ or `Space cd` ⭐ | Open the folder of the current file |

### Inside the file browser

A folder is shown as normal text, so you edit it like text and then save with `:w`:

- **Rename:** change the name.
- **Delete:** remove the line with `dd`. **This is permanent once you confirm. It doesn't go to the Recycle Bin.**
- **Create:** add a line with the new name. End it with `/` to make a folder.
- **Move or copy:** cut or copy the line and paste it in another folder.

It asks you to confirm before changing anything.

| Key | What it does |
|---|---|
| `Enter` | Open the file or folder |
| `-` | Go up one folder |
| `_` | Go to the folder Neovim was started in |
| `Ctrl+p` | Preview |
| `Ctrl+s` / `Ctrl+h` / `Ctrl+t` | Open in a split to the side / split below / new tab |
| `g.` | Show or hide hidden files |
| `gs` | Change the sort order |
| `gx` | Open in its default Windows/Linux app |
| `` ` `` / `g~` | Make this the working folder / only for this tab |
| `g\` | Show the trash (not used for deletes in this setup) |
| `Ctrl+l` | Refresh |
| `g?` | Show all keys |
| `Ctrl+c` | Close |

## Code

These need a language server, so they work in the languages set up in `lua/plugins/lsp.lua`.

| Key | What it does |
|---|---|
| `K` | Show documentation (press again to enter the popup, `q` to close it) |
| `gd` ⭐ | Go to where it's defined (`Ctrl+o` goes back) |
| `grr` | List everywhere it's used |
| `gri` | Go to the implementation |
| `grt` | Go to the type's definition |
| `grn` | Rename it everywhere |
| `gra` | Show quick fixes (also works on a selection) |
| `grx` | Run the action shown above the line, such as "Run test" |
| `gO` | Outline of the current file |
| `Space tf` ⭐ | Turn format on save off or on (available once a file is open) |
| `an` / `in` | While selecting: grow / shrink the selection by code block |

## Errors and warnings

| Key | What it does |
|---|---|
| `Space e` ⭐ | Show the full message (`Ctrl+w d` does the same) |
| `]d` / `[d` | Next / previous problem |
| `]D` / `[D` | Last / first problem in the file |

## Suggestions while typing

These work in insert mode.

| Key | What it does |
|---|---|
| `Tab` | Accept the suggestion, or jump to the next blank in a snippet |
| `Shift+Tab` | Previous blank in a snippet |
| `Ctrl+n` / `Ctrl+p` or arrows | Next / previous suggestion |
| `Ctrl+Space` | Open suggestions, or show / hide their documentation |
| `Ctrl+f` / `Ctrl+b` | Scroll the documentation down / up |
| `Ctrl+k` | Show or hide the function's parameters |
| `Ctrl+e` | Close suggestions |

## Git

### In a file

| Key | What it does |
|---|---|
| `]h` ⭐ / `[h` ⭐ | Next / previous change |
| `Space hp` ⭐ | Preview the change |
| `Space hs` ⭐ | Stage the change, or unstage it |
| `Space hr` ⭐ | Undo the change (goes back to the last staged or committed version) |
| `Space hb` ⭐ | Show who last changed this line |

### Git status window

| Key | What it does |
|---|---|
| `Space gs` ⭐ | Open Git status |
| `s` / `u` | Stage / unstage the file under the cursor |
| `=` | Show or hide its changes |
| `cc` | Commit (write a message, then `:wq`) |
| `X` | Discard the change. **Be careful with this one.** |
| `Enter` | Open the file |
| `g?` | Show all keys |
| `gq` | Close |

## Editing helpers

### Surround text with quotes or brackets

| Key | What it does |
|---|---|
| `saiw"` ⭐ | Put `"` around the word (`sa`, then what to surround, then the character) |
| `sa"` ⭐ | Same, around selected text |
| `sd"` ⭐ | Delete the surrounding `"` |
| `sr"'` ⭐ | Replace surrounding `"` with `'` |
| `sf"` / `sF"` | Jump to the next / previous surrounding `"` |
| `sh"` | Highlight the surrounding `"` |

- `sf`, `sF` and `sh` start working after the first time you use `sa`, `sd` or `sr`.
- Add `n` or `l` to use the next or last (previous) pair instead: `sdn"` deletes the next pair of quotes.
- Vim's normal `s` key is replaced by these. Use `cl` instead.

### Comments and lines

| Key | What it does |
|---|---|
| `gcc` | Comment or uncomment the line |
| `gc` | Same, for selected text |
| `]` then `Space` | Add an empty line below |
| `[` then `Space` | Add an empty line above |
| `>>` / `<<` | Indent / unindent the line |
| `gx` | Open the link under the cursor |

Closing brackets and quotes are added automatically as you type.

### Multiple cursors

| Key | What it does |
|---|---|
| `Q` | Add or remove a cursor here |
| `Ctrl+l` | Remove the extra cursors |
| `gQ` | Bring them back |

## Windows and open files

| Key | What it does |
|---|---|
| `:vs` / `:sp` | Split to the side / below |
| `Ctrl+w` then `h` `j` `k` `l` | Move to the split in that direction |
| `Ctrl+w q` | Close the split |
| `Ctrl+w =` | Make splits equal in size |
| `]b` / `[b` | Next / previous open file |
| `gt` / `gT` | Next / previous tab |
| `]q` / `[q` | Next / previous item in the results list |
| `ZR` | Restart Neovim |

## Commands

| Command | What it does |
|---|---|
| `:Tutor` | Neovim's built-in lesson |
| `:Lazy` | Manage plugins (`U` updates, `q` closes) |
| `:Mason` | Manage language servers (Windows only in this setup) |
| `:checkhealth vim.lsp` | See which language servers are running |
| `:Git push`, `:Git pull` | Run any Git command |
| `:map` | List every active shortcut |

## Where to change things

| File | What's in it |
|---|---|
| `lua/config/options.lua` | Editor settings, such as indentation |
| `lua/config/keybinds.lua` | General shortcuts |
| `lua/config/autocmds.lua` | Automatic behavior, such as 2-space indentation for JSON |
| `lua/plugins/colors.lua` | Theme and status line |
| `lua/plugins/editor.lua` | File browser, surround, brackets, key popup |
| `lua/plugins/git.lua` | Git shortcuts |
| `lua/plugins/lsp.lua` | Language servers, formatting, suggestions |
| `lua/plugins/telescope.lua` | Search shortcuts |
| `lua/plugins/treesitter.lua` | Syntax highlighting |
