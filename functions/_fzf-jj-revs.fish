function _fzf-jj-revs --description "Search for jujutsu revision ids"
    jj root --quiet &>/dev/null; or return

    set -f template '
        author.timestamp().format("%F") ++ " " ++
        change_id.shortest(7) ++ " " ++
        description.first_line() ++ " " ++
        bookmarks ++ "\n"'
    set -f cmd jj log \
        --template "$template" \
        --ignore-working-copy \
        --no-graph \
        --color=always
    set -f reload_cmd (string join -- ' ' (string escape -- $cmd))
    set -f revs ($cmd \
        | fzf --ansi --layout=reverse --multi --accept-nth=2 --preview-window=66% \
        --header="Default revisions (Alt-A: show all)" \
        --bind="alt-a:change-header(All revisions [Alt-S: show default])+reload($reload_cmd --revisions '..')" \
        --bind="alt-s:change-header(Default revisions [Alt-A: show all])+reload($reload_cmd)" \
        --preview="jj show --git --stat --ignore-working-copy --color=always {2}")

    if test $status -eq 0
        commandline --current-token --replace (string join -- " " (string escape -- $revs))
    end

    commandline --function repaint
end
