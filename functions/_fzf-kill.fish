function _fzf-kill --description "Search and kill selected processes"
    set -f uid (id -u)
    set -f pids (ps -U $uid -o user,pid,ppid,tty,time,args \
        | fzf --multi --layout=reverse \
        --bind="ctrl-r:reload(ps -U $uid -o user,pid,ppid,tty,time,args)" \
        --header="Press CTRL-R to reload" \
        --header-lines=1 \
        | awk '{print $2}')

    if test "x$pids" != "x"
        echo $pids | xargs kill -9
    end
    commandline --function repaint
end
