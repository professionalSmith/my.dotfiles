alias activate="source .venv/bin/activate"
alias isort="isort -l 120 --force-single-line-imports"

# Required for pipx.
export PATH="$PATH:$HOME/.local/bin"
export PYTHONDONTWRITEBYTECODE=1

show-python-environment() {
    which python && python --version
    which pip && pip --version
}
