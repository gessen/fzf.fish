function _fzf-git-branches --description "Search for git branches"
    git rev-parse HEAD &>/dev/null; or return

    set -f cmd git for-each-ref \
        --sort=committerdate \
        --sort=HEAD \
        --format='%(refname:short)' \
        --exclude='refs/remotes/*/HEAD' \
        refs/heads
    set -f reload_cmd (string join -- ' ' (string escape -- $cmd))
    set -f branches ($cmd \
        | fzf --layout=reverse --tac --multi --preview-window=66% \
        --header="Local branches (Alt-A: show all)" \
        --bind="alt-a:change-header(All branches [Alt-S: show local])+reload($reload_cmd refs/remotes)" \
        --bind="alt-s:change-header(Local branches [Alt-A: show all])+reload($reload_cmd)" \
        --preview="git log --oneline --max-count 100 --color=always {} --")

    if test $status -eq 0
        commandline --current-token --replace (string join -- " " (string escape -- $branches))
    end

    commandline --function repaint
end
