# picks the rose pine skin matching the terminal's light/dark mode (CSI ?996n -> 997;1 dark, 997;2 light)
function k9s --wraps k9s
    set -l skin rose-pine
    if isatty stdin; and isatty stdout
        set -l saved (stty -g </dev/tty)
        stty -echo -icanon min 0 time 2 </dev/tty
        printf '\e[?996n' >/dev/tty
        set -l reply (dd bs=1 count=9 </dev/tty 2>/dev/null)
        stty $saved </dev/tty
        string match -q '*997;2n' -- $reply; and set skin rose-pine-dawn
    end
    K9S_SKIN=$skin command k9s $argv
end
