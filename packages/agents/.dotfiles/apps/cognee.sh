# Talk to the plugin's local server (same data the Claude plugin uses) instead of
# letting cognee-cli open its own empty store. Uses the plugin venv's CLI, the
# only install, so client and server versions always match.
cognee() {
    COGNEE_API_KEY="${COGNEE_API_KEY:-$(python3 -I -c 'import json,os;print(json.load(open(os.path.expanduser("~/.cognee-plugin/api_key.json")))["api_key"])' 2>/dev/null)}" \
        "$HOME/.cognee-plugin/venv/bin/cognee-cli" --api-url "${COGNEE_BASE_URL:-http://localhost:8011}" "$@"
}
export COGNEE_BACKEND=local
