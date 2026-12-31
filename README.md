# sbx-wrapper

Launch an OpenCode sandbox for the current project, creating it on first use.

## Usage

Run from your project directory:

```sh
./sbx-wrapper.sh        # open the sandbox
./sbx-wrapper.sh acp    # run OpenCode in ACP mode (for editor integration)
```

## How it works

- Names the sandbox after the current directory (non-alphanumeric characters removed).
- If the sandbox doesn't exist yet, creates it with `sbx create --pull missing` and seeds it with:
  - your host `~/.config/opencode/AGENTS.md`, appended to the sandbox's `AGENTS.md`
  - an OpenCode `cli.json` using the `system` theme
- Reuses the sandbox as-is on subsequent runs (seeding happens only at creation).

## Requirements

- `sbx` on `PATH`
- `~/.config/opencode/AGENTS.md` on the host
