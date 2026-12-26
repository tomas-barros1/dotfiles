set -gx EDITOR nvim
set -gx VISUAL nvim
set -gx SUDO_EDITOR nvim

set -gx fish_greeting ""
set -gx fish_prompt_pwd_dir_length 999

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
--preview 'bat -n --theme=\"Catppuccin Mocha\" --color=always {}' \
--bind 'ctrl-/:change-preview-window(down|hidden)'"

if status is-interactive
    fish_config theme choose catppuccin-mocha

    set -l cache_root $HOME/.cache
    set -q XDG_CACHE_HOME; and set cache_root $XDG_CACHE_HOME
    set -l cache_dir $cache_root/fish/init
    mkdir -p $cache_dir

    # zoxide (cached)
    if type -q zoxide
        set -l cache $cache_dir/zoxide.fish
        if not test -f $cache; or test (command -s zoxide) -nt $cache
            zoxide init fish > $cache
        end
        source $cache
    end

    # fzf (cached)
    if type -q fzf
        set -l cache $cache_dir/fzf.fish
        if not test -f $cache; or test (command -s fzf) -nt $cache
            fzf --fish > $cache
        end
        source $cache
    end

    # starship (cached)
    if type -q starship
        set -l cache $cache_dir/starship.fish
        if not test -f $cache; or test (command -s starship) -nt $cache
            starship init fish > $cache
        end
        source $cache
    end

    # mise (cached)
    if type -q mise
        set -l cache $cache_dir/mise.fish
        if not test -f $cache; or test (command -s mise) -nt $cache
            mise activate fish > $cache
        end
        source $cache
    end
end
