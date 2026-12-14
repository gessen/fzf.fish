status is-interactive || exit

function _fzf-fish-erase-bindings
    for binding in ctrl-x,ctrl-k:_fzf-kill ctrl-g,ctrl-b:_fzf-git-branches \
        ctrl-g,ctrl-l:_fzf-git-hashes ctrl-g,ctrl-t:_fzf-git-tags \
        ctrl-j,ctrl-b:_fzf-jj-bookmarks ctrl-j,ctrl-l:_fzf-jj-revs alt-x:_fzf-backward-cd
        set -l parts (string split -m 1 : $binding)
        set -l current (bind --user --mode $argv[1] $parts[1] 2>/dev/null)
        if test "$current" = "bind $parts[1] $parts[2]"; or test "$current" = "bind -M $argv[1] $parts[1] $parts[2]"
            bind --erase --user --silent --mode $argv[1] $parts[1]
        end
    end
end

function _fzf-fish-key-bindings --on-variable fish_key_bindings
    set -l modes
    if test "$fish_key_bindings" = fish_default_key_bindings
        set modes default insert
    else
        set modes insert default
    end

    _fzf-fish-erase-bindings $modes[2]
    bind --mode $modes[1] ctrl-x,ctrl-k _fzf-kill
    bind --mode $modes[1] ctrl-g,ctrl-b _fzf-git-branches
    bind --mode $modes[1] ctrl-g,ctrl-l _fzf-git-hashes
    bind --mode $modes[1] ctrl-g,ctrl-t _fzf-git-tags
    bind --mode $modes[1] ctrl-j,ctrl-b _fzf-jj-bookmarks
    bind --mode $modes[1] ctrl-j,ctrl-l _fzf-jj-revs
    bind --mode $modes[1] alt-x _fzf-backward-cd
end

_fzf-fish-key-bindings

function _fzf-uninstall --on-event fzf_uninstall
    for mode in default insert
        _fzf-fish-erase-bindings $mode
    end
    functions --erase _fzf-backward-cd _fzf-git-branches _fzf-git-hashes _fzf-git-tags \
        _fzf-jj-bookmarks _fzf-jj-revs _fzf-kill _fzf-fish-erase-bindings _fzf-fish-key-bindings _fzf-uninstall
end
