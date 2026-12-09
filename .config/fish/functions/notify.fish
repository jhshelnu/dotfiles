# like `time`: runs a command and reports it via OSC 7501 (working, then done/error) so a terminal notifies when it ends
function notify --wraps command
    # wrappers run `notify command foo` to avoid recursing, so leave that prefix out of the name shown
    set -l shown $argv
    test "$shown[1]" = command; and set -e shown[1]
    # title/msg must be base64 with no newline; app accepts only a plain token, so it gets the program name
    set -l title (printf %s (string join " " -- (string escape -- $shown)) | base64 | string join "")
    set -l app (string replace -ra '[^A-Za-z0-9._-]' '' -- (path basename -- $shown[1]))
    printf '\e]7501;state=working:app=%s:title=%s\e\\\\' $app $title >/dev/tty

    # ctrl-c cancels this function before the end report, so report once the command line finishes instead
    function __notify_interrupted --on-event fish_postexec --inherit-variable app --inherit-variable title
        functions -e __notify_interrupted
        printf '\e]7501;state=error:app=%s:title=%s:msg=%s\e\\\\' $app $title (printf interrupted | base64) >/dev/tty
    end

    # fish can't run the `command` keyword from a variable, so call it directly
    if test "$argv[1]" = command
        command $shown
    else
        $argv
    end
    set -l s $status
    functions -e __notify_interrupted
    set -l state done
    test $s -ne 0; and set state error
    printf '\e]7501;state=%s:app=%s:title=%s:msg=%s\e\\\\' $state $app $title (printf 'exit %s' $s | base64) >/dev/tty
    return $s
end
