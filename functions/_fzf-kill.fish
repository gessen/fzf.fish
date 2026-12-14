function _fzf-kill --description "Search and kill selected processes"
    set -f ps_cmd ps -U (id -u) -o user,pid,ppid,tty,time,args
    set -f selection ($ps_cmd \
        | fzf --multi --layout=reverse --expect=ctrl-k --no-print-query \
        --bind="ctrl-r:reload($ps_cmd)" \
        --header="Enter: terminate | CTRL-K: force kill | CTRL-R: reload" \
        --header-lines=1)

    if test $status -eq 0
        set -f signal TERM
        if test "$selection[1]" = ctrl-k
            set signal KILL
        end

        set -f pids (string match -rg '^\s*\S+\s+([0-9]+)\s' -- $selection[2..-1])
        if set -q pids[1]
            kill -$signal -- $pids
        end
    end
    commandline --function repaint
end
