# Terminal IDE

One terminal window with your editor and file tree, a shell, and an AI agent side by side. A fuzzy picker switches folders. Course folders open with the AI off.

[Setup](#setup) · [Shortcuts](#shortcuts) · [AI on and off](#ai-on-and-off) · [Models](#models) · [Make it yours](#make-it-yours)

| Part | Job |
| --- | --- |
| Ghostty | The terminal app |
| tmux | Splits the window into panes and keeps one session per folder |
| Neovim with LazyVim | The editor: file tree, search, completion, errors, debugging |
| sidekick.nvim | Sends code from the editor to the agent in the next pane |
| OpenCode | The AI agent. It works with local, hosted and Claude models |
| Ollama | Runs a model on this Mac |
| `dev` | A small script that opens a folder with all of the above |

## Setup

For a Mac. Run these one at a time in Terminal.

1. Install Apple's compiler and git, then wait for the pop-up to finish.

   ```sh
   xcode-select --install
   ```

2. Install Homebrew from <https://brew.sh>. When it finishes, run the "Next steps" lines that it prints.

3. Sign in to GitHub and download this repo. It is private, so the sign-in is needed. Keep it at `~/dotfiles`: the links and the Ghostty cursor effects point there.

   ```sh
   brew install gh
   gh auth login
   gh repo clone fisher-mw/dotfiles ~/dotfiles
   ```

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

7. Set up the local model that OpenCode uses. The download is about 4 GB.

   ```sh
   brew services start ollama
   ollama pull qwen3.5:4b
   ollama create qwen-local -f ~/dotfiles/opencode/Modelfile
   ```

   Claude Code is optional. Install it with `brew install --cask claude-code`, run `claude` once to sign in, then open it with `dev --agent claude`.

8. Open Ghostty and run `dev ~/code`. The first start takes a few minutes while Neovim downloads its plugins and language tools.

If something looks wrong, run `:checkhealth` inside Neovim. To update later, run `git pull` in `~/dotfiles`, then `:Lazy restore` in Neovim.

## Shortcuts

`Ctrl-a f` means press `Ctrl-a`, let go, then press `f`. `Space a t` means press the three keys in turn. Editor shortcuts work in normal mode unless noted.

**If you only learn a few:** `Space` shows the editor's menu, `Space Space` finds a file, `Space /` searches in all files, `Ctrl-h/j/k/l` moves between panes, and `Ctrl-a f` switches project.

### Open a project (in the shell)

| Command | Does |
| --- | --- |
| `dev` | Pick a folder from a list |
| `dev .` | Open the current folder |
| `dev --no-ai .` | Open it with AI off |
| `dev --agent claude .` | Open it with another agent, in its own session |
| `v file` | Open a file in Neovim |
| `lg` | Git screen |
| `z name` | Jump to a folder you have visited |
| `Ctrl-r` | Search command history |
| `Ctrl-t` | Insert a file name |

### Panes and projects (tmux)

| Keys | Does |
| --- | --- |
| `Ctrl-h` `j` `k` `l` | Move left, down, up or right between panes and editor splits |
| `Ctrl-a f` | Open another project |
| `Ctrl-a s` | Switch between projects that are already open |
| `Ctrl-a z` | Make one pane full screen, and back |
| `Ctrl-a \|` or `Ctrl-a -` | Split right or down |
| `Ctrl-a H` `J` `K` `L` | Resize the pane |
| `Ctrl-a c` | New window |
| `Ctrl-a 1` to `9` | Go to a window by number |
| `Ctrl-a x` | Close the pane |
| `Ctrl-a g` | Git screen |
| `Ctrl-a [` | Scroll and copy: `v` selects, `y` copies, `q` leaves |
| `Ctrl-a d` | Leave everything running and return to a plain shell |
| `Ctrl-a r` | Reload the tmux settings |

In a plain shell, `Ctrl-a` twice jumps to the start of the line, and `Ctrl-a` then `Ctrl-l` clears the screen. The single presses are used by tmux.

### Files and search

| Keys | Does |
| --- | --- |
| `Space e` | Show or hide the file tree |
| `Space Space` | Find a file |
| `Space /` | Search in all files |
| `Space f r` | Recent files |
| `Space ,` | List open files |
| `H` / `L` | Previous / next open file |
| `Space b d` | Close the file |
| `Space s r` | Search and replace across files |
| `Space s k` | Search every shortcut |
| `Ctrl-s` | Save, in any mode |
| `Space q q` | Quit Neovim |

### Edit

| Keys | Does |
| --- | --- |
| `jk` | Leave insert mode |
| `s` | Jump to any text on screen: type a few letters, then the label |
| `gcc` | Comment a line. `gc` comments a selection |
| `Option-j` / `Option-k` | Move the line down / up (left Option key) |
| `gsaiw"` | Put quotes around a word |
| `gsr"'` | Change double quotes to single |
| `gsd"` | Remove the quotes |
| `u` / `Ctrl-r` | Undo / redo |

### Code

| Keys | Does |
| --- | --- |
| `gd` | Go to the definition. `Ctrl-o` goes back |
| `gr` | Find everywhere it is used |
| `K` | Show documentation |
| `Space c r` | Rename everywhere |
| `Space c a` | Suggested fixes |
| `Space c f` | Format the file |
| `Space c d` | Show the full error on this line |
| `]d` / `[d` | Next / previous error or warning |
| `Space x x` | List all errors and warnings |

### Debug

| Keys | Does |
| --- | --- |
| `Space d b` | Add or remove a breakpoint |
| `Space d c` | Start, or continue |
| `Space d i` / `Space d O` / `Space d o` | Step into / over / out |
| `Space d u` | Show or hide the debugger panels |
| `Space d t` | Stop |

### Git

| Keys | Does |
| --- | --- |
| `Space g g` | Git screen (lazygit) |
| `Space g d` | See your changes |
| `Space g b` | Who last changed this line |

### AI agent

These exist only when AI is on.

| Keys | Does |
| --- | --- |
| `Space a t` | Send the code under the cursor, or the selection |
| `Space a f` | Send the current file |
| `Space a v` | Send exactly the selected text |
| `Space a p` | Pick a ready-made prompt |
| `Space a a` | Show or hide the agent |

### Learning and display

| Keys | Does |
| --- | --- |
| `Space u k` | Vim coach on or off |
| `Space u v` | Motion hints on or off |
| `Space u S` | Smooth scrolling on or off |
| `Space u f` | Format on save, on or off |
| `:Tutor` | Neovim's own tutorial |
| `:VimBeGood` | Practice games, in an empty file |

### Ghostty

| Keys | Does |
| --- | --- |
| `Cmd-Shift-,` | Reload the Ghostty settings |
| `Cmd-+` / `Cmd--` / `Cmd-0` | Bigger / smaller / normal text |

## AI on and off

A folder opens with AI off if it, or any folder above it, contains a file named `.noai`. So one `.noai` in `~/school` covers every course. In that mode there is no agent pane and the editor's AI plugin isn't loaded. The status line says `AI off`.

You still get completion and error checking. Those come from language tools, not from an AI.

This is a default, not a lock. You can still type an agent's name in the shell.

## Models

OpenCode opens with the local model. Type `/models` inside it to switch. Settings are in `opencode/opencode.json`:

- It asks before it edits a file or runs a command. Only `git status`, `git diff` and `git log` run without asking.
- OpenCode's own hosted models are turned off, so code is not sent to them. Remove the `policies` entry to use them.
- The local model answers without thinking first, which is much faster. For a harder question, pick its `think` variant.
- Check the local model's work with `git diff`. It is small, and it sometimes says it fixed something when it did not.
- `limit.context` must match `num_ctx` in `opencode/Modelfile`. After changing the Modelfile, run the `ollama create` line from [Setup](#setup) again.

`DEV_AGENT` in `dev/config` sets which agent opens by default. A project that is already open keeps its agent until you close it: run `tmux kill-session` inside it, then `dev` again.

## Languages

Python, C and C++, Java, and JavaScript and TypeScript are on to start with.

To change them, run `:LazyExtras` in Neovim, move to a `lang.` line, press `x`, then restart Neovim. The language itself (for example Go) comes from `Brewfile`.

## Make it yours

| File | What to change there |
| --- | --- |
| `nvim/lua/config/keymaps.lua` | Shortcuts |
| `nvim/lua/config/options.lua` | Editor behaviour |
| `nvim/lua/plugins/ui.lua` | Layout |
| `nvim/colors/tokyonight-brutal.lua` | Editor colours. Ghostty and tmux keep their own copies |
| `tmux/tmux.conf` | Panes and the top bar |
| `ghostty/config.ghostty` | Font, terminal colours and which cursor effects run |
| `ghostty/shaders/` | Cursor effect settings, at the top of each file |
| `dev/config` | Project folders and agent |
| `opencode/` | Models and what the agent may do without asking |

`nvim/lazy-lock.json` pins the plugin versions that were tested. `:Lazy update` moves to newer ones, and `:Lazy restore` returns to the pinned ones.

## What was tested

On macOS, on 23 December 2026, with Neovim 0.13.0, tmux 3.8a and Ghostty 1.4.0:

- Neovim and tmux start with these settings, and Ghostty accepts its config
- The custom and LazyVim shortcuts listed above are set in Neovim. Each one was not tried by hand

On Linux, on the same date, before the red theme, cursor effects and learning plugins were added:

- The installer, including the dry run, a second run, and backing up an existing config
- `dev`, the folder picker, the pop-up switcher and moving between panes
- Sending a file, a line and a selection to a stand-in program named `claude`
- A file changed outside Neovim reloading by itself
- AI off through `.noai` and `--no-ai`
- Error checking in Python, C and TypeScript

Not tested:

- The setup steps from start to finish on a new Mac
- The Java language tools
- The debugger

## Undo

Remove the links that `install.sh` made, rename the `.backup-` copies back, and delete the `source` line that mentions `dev.zsh` from `~/.zshrc`.
