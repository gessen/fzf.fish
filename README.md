# fzf.fish

Integration of [fzf](https://github.com/junegunn/fzf) with fish shell.

## Installation

Requires fish 4 or later.

Git is needed for the Git selectors, Jujutsu (`jj`) for the Jujutsu selectors,
and `tree` for the directory preview. The directory and process selectors also
use standard command-line utilities: `awk`, `head`, `id`, and `ps`.

1. Install [fzf](https://github.com/junegunn/fzf) by following its [installation instruction](https://github.com/junegunn/fzf#installation).
2. Copy content of `conf.d` and `functions` directories to your `~/.config/fish`.

## Usage

- `alt-x` to change directory backward
- `ctrl-x + ctrl-k` to display a list of processes to kill
- `ctrl-g + ctrl-b` to display git branches
- `ctrl-g + ctrl-t` to display git tags
- `ctrl-g + ctrl-l` to display git hashes
- `ctrl-j + ctrl-b` to display jujutsu bookmarks
- `ctrl-j + ctrl-l` to display jujutsu revisions

Press `Enter` to accept a selection or `Esc` to cancel. In the Git, Jujutsu,
and process selectors, use `Tab` or `Shift-Tab` to select multiple entries.
Git and Jujutsu selections replace the current command-line token.

Inside the branch and commit selectors, `alt-a` includes all branches and
`alt-s` restores local branches or the current branch's commits, respectively.

Inside the bookmark selector, `alt-a` includes all bookmarks and `alt-s`
restores local bookmarks.

Inside the revision selector, `alt-a` includes all revisions and `alt-s`
restores only default ones.

Inside the process selector, `ctrl-r` refreshes the list. `Enter` sends `SIGTERM`
to the selected processes so they can clean up before exiting. If they do not
exit, reopen the selector and press `ctrl-k` to send `SIGKILL`, which terminates
them immediately without cleanup and may lose unsaved work.

### License

[UNLICENSE](UNLICENSE)
