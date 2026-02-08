if status is-interactive
    set -U fish_greeting "──────────────────────────── Welcome, my liege. ────────────────────────────"
    set -Ux EDITOR nvim
    set -Ux VISUAL nvim

    fastfetch

    # Aliases para o eza
    alias ls='eza --icons=always --group-directories-first'
    alias ll='eza -l --icons=always --group-directories-first'
    alias la='eza -a --icons=always --group-directories-first'
    alias lla='eza -la --icons=always --group-directories-first'
    alias tree='eza --tree --icons=always'
end

if status is-interactive
    and not set -q TMUX
    and test -z "$NO_TMUX"
    and type -q tmux
    if tmux has-session -t Main 2>/dev/null
        set -l attached (tmux display-message -p -t Main "#{?session_attached,1,0}" 2>/dev/null)
        if test "$attached" = "0"
            exec tmux attach -t Main
        end
    else
        exec tmux new-session -s Main
    end
end
# Ativa as integrações do fzf
fzf_configure_bindings --history=\cr --variables=\cv --processes=\cp
