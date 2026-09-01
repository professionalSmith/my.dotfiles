[[ $commands[kubectl] ]] && source <(kubectl completion zsh)

if command -v kubecolor >/dev/null 2>&1; then
    alias kubectl='kubecolor'
fi

alias k='kubectl'
