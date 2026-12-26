set -gx EDITOR nvim
set -gx VISUAL nvim
set -gx SUDO_EDITOR nvim

set -gx fish_greeting ""
set -g fish_prompt_pwd_dir_length 0

set -gx --path PATH \
    $HOME/.dotnet/tools \
    $HOME/.cargo/bin \
    $HOME/.local/bin \
    $HOME/.local/scripts \
    $PATH

set -gx FZF_DEFAULT_OPTS "\
--color=bg+:#313244,bg:#1E1E2E,spinner:#F5E0DC,hl:#F38BA8 \
--color=fg:#CDD6F4,header:#F38BA8,info:#CBA6F7,pointer:#F5E0DC \
--color=marker:#B4BEFE,fg+:#CDD6F4,prompt:#CBA6F7,hl+:#F38BA8 \
--color=selected-bg:#45475A \
--color=border:#6C7086,label:#CDD6F4"

set -gx FZF_CTRL_T_OPTS "\
--style full \
--walker-skip .git,node_modules,target \
--preview 'if command -q bat; bat -n --theme="Catppuccin Mocha" --color=always {} 2>/dev/null || bat -n --color=always {}; else command ls -lah {}; end' \
--bind 'ctrl-/:change-preview-window(down|hidden)'"

if status is-interactive
    fish_config theme choose catppuccin-mocha

    set -l cache_root $HOME/.cache
    if set -q XDG_CACHE_HOME; and test -n "$XDG_CACHE_HOME"
        set cache_root $XDG_CACHE_HOME
    end
    set -l cache_dir $cache_root/fish/init
    if command mkdir -p $cache_dir 2>/dev/null
        function __fish_source_cached_init --argument-names cache_name cache_root
            set -l cache_path $cache_root/$cache_name.fish
            set -l generator $argv[3..-1]
            set -l generator_path (command -s $generator[1])
            test -n "$generator_path"; or return

            if not test -f $cache_path; or test $generator_path -nt $cache_path
                set -l temporary_path $cache_path.$fish_pid.tmp
                if $generator >$temporary_path
                    command mv -f $temporary_path $cache_path
                else
                    command rm -f $temporary_path
                end
            end

            if test -f $cache_path
                source $cache_path
            end
        end

        __fish_source_cached_init zoxide $cache_dir zoxide init fish
        __fish_source_cached_init fzf $cache_dir fzf --fish
        __fish_source_cached_init starship $cache_dir starship init fish
        __fish_source_cached_init mise $cache_dir mise activate fish
        functions -e __fish_source_cached_init
    end
end
