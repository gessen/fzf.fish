function _fzf-kill --description "Search and kill selected processes"
    set -f uid (id -u)
    set -f selection (ps -U $uid -o user,pid,ppid,tty,time,args \
        | fzf --multi --layout=reverse --expect=ctrl-k \
        --bind="ctrl-r:reload(ps -U $uid -o user,pid,ppid,tty,time,args)" \
        --header="Enter: terminate | CTRL-K: force kill | CTRL-R: reload" \
        --header-lines=1)

    if test $status -eq 0
        set -f signal TERM
        if test "$selection[1]" = ctrl-k
            set signal KILL
        end
        set -f pids (printf '%s\n' $selection[2..-1] | awk '$2 ~ /^[0-9]+$/ {print $2}')
        if test (count $pids) -gt 0
            kill -$signal -- $pids
        end
    end
    commandline --function repaint
end
