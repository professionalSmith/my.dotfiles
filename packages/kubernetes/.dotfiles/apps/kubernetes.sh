[[ $commands[kubectl] ]] && source <(kubectl completion zsh)

if command -v kubecolor >/dev/null 2>&1; then
    alias kubectl='kubecolor'
fi

alias k='kubectl'
alias kc='kubectl config'

alias kc-current='kubectl config current-context'
alias kc-use='kubectl config use-context'
alias kd-deployment='kubectl describe deployment'
alias kd-pod='kubectl describe pod'
alias kd-service='kubectl describe service'
alias kg-all='kubectl get all'
alias kg-deployment='kubectl get deployment'
alias kg-deployments='kubectl get deployments'
alias kg-namespace='kubectl get namespace'
alias kg-namespaces='kubectl get namespaces'
alias kg-node='kubectl get node'
alias kg-nodes='kubectl get nodes'
alias kg-pod='kubectl get pod'
alias kg-pods='kubectl get pods'
alias kg-service='kubectl get service'
alias kg-services='kubectl get services'
