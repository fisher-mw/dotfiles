# Neovim terminal setup (draft)

One terminal window with your editor and file tree, a shell, and an AI agent side by side. A fuzzy picker switches folders. Course folders open with the AI off.

| Part | Job |
| --- | --- |
| Ghostty | The terminal app |
| tmux | Splits the window into panes and keeps one session per folder |
| Neovim with LazyVim | The editor: file tree, search, completion, errors, debugging |
| sidekick.nvim | Sends code from the editor to the agent in the next pane |
| `dev` | A small script that opens a folder with all of the above |

## Install on your Mac

Run these one at a time in Terminal.

1. Install Apple's compiler and git, then wait for the pop-up to finish.

   ```sh
   xcode-select --install
   ```

2. Install Homebrew from <https://brew.sh>. When it finishes, run the "Next steps" lines that it prints.

3. Put this folder at `~/dotfiles`. Everything links back to it, so keep it there.

4. Install the apps. Open `Brewfile` first and remove any language you don't use.

   ```sh
   cd ~/dotfiles
   brew bundle
   ```

5. See what the installer would change, then run it. It renames anything already in the way and deletes nothing.

   ```sh
   sh install.sh --dry-run
   sh install.sh
   ```

6. Make your project folders and turn AI off for school.

   ```sh
   mkdir -p ~/code ~/school
   touch ~/school/.noai
   ```

7. Install Claude Code, the agent that opens beside your editor. To use another one later, install it and change `DEV_AGENT` in `dev/config`.

   ```sh
   brew install --cask claude-code
   ```

8. Open Ghostty and run `dev ~/code`. The first start takes a few minutes while Neovim downloads its plugins and language tools. Run `:checkhealth` inside Neovim if something looks wrong.

## Everyday use

| Do this | To |
| --- | --- |
| `dev` | Pick a folder from a list |
| `dev .` | Open the current folder |
| `dev --no-ai .` | Open it with AI off |
| `Ctrl-a` then `f` | Switch folder from inside tmux |
| `Ctrl-a` then `s` | Switch between folders that are already open |
| `Ctrl-h` `j` `k` `l` | Move between panes and editor splits |
| `Ctrl-a` then `z` | Make one pane full screen, and back |
| `Ctrl-a` then `\|` or `-` | Split right or down |
| `Ctrl-a` then `g` | Git screen |
| `Ctrl-a` then `d` | Leave everything running and return to a plain shell |
| `Space` | Show every editor command |
| `Space e` | Show or hide the file tree |
| `Space Space` | Find a file |
| `Space /` | Search in all files |
| `Space a t` | Send the code under the cursor, or the selection, to the agent |
| `Space a f` | Send the current file to the agent |

In a plain shell, `Ctrl-a` twice jumps to the start of the line, and `Ctrl-a` then `Ctrl-l` clears the screen. The single presses are used by tmux.

## AI on and off

A folder opens with AI off if it, or any folder above it, contains a file named `.noai`. So one `.noai` in `~/school` covers every course. In that mode there is no agent pane and the editor's AI plugin isn't loaded. The status line says `AI off`.

You still get completion and error checking. Those come from language tools, not from an AI.

This is a default, not a lock. You can still type an agent's name in the shell.

## Languages

Python, C and C++, Java, and JavaScript and TypeScript are on to start with. That is a guess.

To change them, run `:LazyExtras` in Neovim, move to a `lang.` line, press `x`, then restart Neovim. The language itself (for example Go) comes from `Brewfile`.

## Make it yours

| File | What to change there |
| --- | --- |
| `nvim/lua/config/keymaps.lua` | Shortcuts |
| `nvim/lua/config/options.lua` | Editor behaviour |
| `nvim/lua/plugins/ui.lua` | Theme and layout |
| `tmux/tmux.conf` | Panes and the top bar |
| `ghostty/config.ghostty` | Font and terminal look |
| `dev/config` | Project folders and agent |

`nvim/lazy-lock.json` pins the plugin versions that were tested. `:Lazy update` moves to newer ones, and `:Lazy restore` returns to the pinned ones.

## What was tested

Tested on Linux on 23 December 2026 with Neovim 0.13.0, LazyVim 16.0.3, tmux 3.8a, fzf 0.76.0 and sidekick.nvim:

- The installer, including the dry run, a second run, and backing up an existing config
- `dev`, the folder picker, the pop-up switcher and moving between panes
- Sending a file, a line and a selection to a stand-in program named `claude`
- A file changed outside Neovim reloading by itself
- AI off through `.noai` and `--no-ai`
- Error checking in Python, C and TypeScript

Not tested:

- Anything on macOS, including the `Brewfile`, Ghostty and its settings, the clipboard and the font
- A real AI agent
- The Java language tools, whose download was blocked on the test machine
- The debugger

## Undo

Remove the links that `install.sh` made, rename the `.backup-` copies back, and delete the `source` line that mentions `dev.zsh` from `~/.zshrc`.
