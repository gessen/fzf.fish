function _fzf-jj-bookmarks --description "Search for jujutsu bookmarks"
    jj root --quiet &>/dev/null; or return

    set -f cmd jj bookmark list \
        --ignore-working-copy \
        --color=always \
        --sort=committer-date
    set -fx reload_local_template 'if(present && !remote, name ++ "\n")'
    set -fx reload_all_template 'if(present, name ++ if(remote, "@" ++ remote) ++ "\n")'
    set -f bookmarks ($cmd --template "$reload_local_template" \
        | fzf --ansi --layout=reverse --multi --preview-window=66% \
        --header="Local bookmarks (Alt-A: show all)" \
        --bind="alt-a:change-header(All bookmarks [Alt-S: show local])+reload($cmd --all-remotes --template \"\$reload_all_template\")" \
        --bind="alt-s:change-header(Local bookmarks [Alt-A: show all])+reload($cmd --template \"\$reload_local_template\")" \
        --preview="jj log --limit 100 --ignore-working-copy --color=always --revisions '::'{}")

    if test $status -eq 0
        commandline --current-token --replace (string join -- " " (string escape -- $bookmarks))
    end

    commandline --function repaint
end
