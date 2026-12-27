export GITHUB_PERSONAL_ACCESS_TOKEN="$(gh auth token)"

alias git-ignored="micro $HOME/.gitignore"
alias git-log-feat='git-log --grep="feat"'
alias git-log-break='git-log --grep="break"'
alias git-log-security='git-log --grep="security"'
alias git-log-fix='git-log --grep="fix"'
alias git-log='git log --pretty=format:"* %s"'
alias git-log-search='git-log --grep'

function git-ignores() {
    curl -sL "https://www.toptal.com/developers/gitignore/api/$@"
}

function git-remove-file-from-latest-commit() {
    local file="$1"
    git reset HEAD "$file"
    git commit --amend --no-edit
}

function git-remove-previous-commit-keep-changes() {
    git reset HEAD~1
}

function git-remove-previous-commit-discard-changes() {
    git reset --hard HEAD~1
}
