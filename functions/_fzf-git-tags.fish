function _fzf-git-tags --description "Search for git tags"
    git rev-parse HEAD &>/dev/null; or return

    set -f cmd git tag --no-column
    set -f tags ($cmd \
        | fzf --layout=reverse --tac --multi --preview-window=66% \
        --preview="git log --oneline --color=always refs/tags/{} --")

    if test $status -eq 0
        commandline --current-token --replace (string join -- ' ' (string escape -- $tags))
    end

    commandline --function repaint
end
