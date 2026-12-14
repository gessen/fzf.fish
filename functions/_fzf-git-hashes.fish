function _fzf-git-hashes --description "Search for git commit hashes"
    git rev-parse HEAD &>/dev/null; or return

    set -f cmd git log \
        --format='%C(green)%C(bold)%cd %C(auto)%h%d %s (%an)' \
        --date=short \
        --color=always
    set -f reload_cmd (string join -- ' ' (string escape -- $cmd))
    set -f hashes ($cmd \
        | fzf --ansi --layout=reverse --multi --accept-nth=2 --preview-window=66% \
        --header="Current branch (Alt-A: show all)" \
        --bind="alt-a:change-header(All refs [Alt-S: show current])+reload($reload_cmd --all)" \
        --bind="alt-s:change-header(Current branch [Alt-A: show all])+reload($reload_cmd)" \
        --preview="git show --stat --patch --color=always {2} --")

    if test $status -eq 0
        commandline --current-token --replace (string join -- " " (string escape -- $hashes))
    end

    commandline --function repaint
end
