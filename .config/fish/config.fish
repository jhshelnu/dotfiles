if status is-interactive
    set -g fish_greeting ''

    # tab title: the running program's name (nvim, claude, ...), or "fish" at the prompt
    function fish_title
        set -l command (string split -f1 ' ' -- $argv[1])
        set -q command[1]; and test -n "$command"; or set command (status current-command)
        echo -- $command
    end

    # vim mode
    fish_vi_key_bindings
    bind -M insert \ca beginning-of-line # ctrl-a in insert mode
    bind -M insert \ce end-of-line # ctrl-e in insert mode
    # tab accepts the autosuggestion if one is showing, otherwise completes as usual
    bind -M insert tab 'if commandline --showing-suggestion; commandline -f accept-autosuggestion; else; commandline -f complete; end'

    # pull in work-specific config if present
    set -l work_config $__fish_config_dir/work.fish
    test -f $work_config && source $work_config

    # configure $PATH
    fish_add_path /opt/homebrew/bin
    fish_add_path /opt/homebrew/sbin
    fish_add_path $HOME/.local/bin
    fish_add_path $HOME/.cargo/bin

    # rich autocompletions
    command -q jj && COMPLETE=fish jj | source
    command -q kubectl && kubectl completion fish | source
    command -q rustup && rustup completions fish | source
    command -q direnv && direnv hook fish | source
    command -q starship && starship init fish | source
    command -q herdr && herdr completion fish | source

    # env vars
    set -gx EDITOR nvim

    # aliases
    alias where which

    # abbreviations
    abbr kc kubectl
end
