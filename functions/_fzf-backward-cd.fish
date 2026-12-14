function _fzf-backward-cd --description "Change directory to an ancestor"
    set -f parent $PWD
    set -f dir (
    while test "$parent" != /
        set parent (path dirname $parent)
        echo $parent
    end | fzf --layout=reverse --select-1 --exit-0 \
        --preview='tree -C -L 3 {} | head -200'
    )

    if test -n "$dir"
        cd -- $dir
    end
    commandline --function repaint
end
