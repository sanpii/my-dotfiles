# If not running interactively, don't do anything
[[ $- != *i* ]] && return

if [ -n "$DISPLAY" -a -z "$TOR" ]
then
    if which tmux 2>&1 >/dev/null
    then
        test -z "$TMUX" && tmux new-session && exit
    fi
fi

for file in $(ls -U ~/.bashrc.d/_* ~/.bashrc.d/[!_]*)
do
    source "$file"
done
