#!/bin/bash
set -eu

sbx-wrapper() {
    local RULESET="$HOME/.config/opencode/AGENTS.md"
    local AGENT="opencode"
    local base="$(tr -cd '[:alnum:]' <<<${PWD##*/})"
    local hash="$(printf '%s' "$PWD" | sha1sum | cut -c1-6)"
    local cwd="$base-$hash"

    if ! sbx ls -q | grep -Fxq -- "$cwd"; then
        if ! sbx create --pull missing --name "$cwd" "$AGENT" "$PWD" >&2; then
            return 1
        fi

        sbx exec -i "$cwd" sh -c 'cat >> /home/agent/.config/opencode/AGENTS.md' <"$RULESET"

        printf '%s' '{"$schema": "https://opencode.ai/v2/cli.json","theme": {"name": "system"}}' |
            sbx exec -i "$cwd" sh -c 'cat > /home/agent/.config/opencode/cli.json'
    fi

    if [[ "${1:-}" == "acp" ]]; then
        exec sbx exec -i "$cwd" "$AGENT" acp
    fi

    exec sbx run --name "$cwd"
}

sbx-wrapper "$@"
