# Install — OpenCode Swarm

## Requirements

- [opencode](https://opencode.ai) ≥ 1.18 (`opencode --version`)
- `bash`, `curl` or `wget`, `tar` (standard on macOS/Linux)

## Global install (recommended)

Installs to `~/.config/opencode/agents/` — available in every project.

```bash
curl -fsSL https://raw.githubusercontent.com/morriszdweck/opencode-swarm/main/install.sh | bash
```

Restart opencode after. Pick `swarm` with Tab or run `/swarm`.

## Clone install

```bash
git clone https://github.com/morriszdweck/opencode-swarm.git
cd opencode-swarm

./install.sh            # global
./install.sh --project  # per-project (.opencode/agents/)
./install.sh --dir /path/to/project  # custom
```

## Per-project install

Commits agents into your repo so teammates get swarm automatically:

```bash
./install.sh --project
git add .opencode/agents/ .opencode/skills/
git commit -m "add opencode swarm"
```

Per-project overrides global. Good for teams.

## Manual copy

```bash
# global
mkdir -p ~/.config/opencode/agents ~/.config/opencode/skills
cp agents/*.md ~/.config/opencode/agents/
cp -r skills/opencode-swarm ~/.config/opencode/skills/

# project
mkdir -p .opencode/agents
cp agents/*.md .opencode/agents/
```

## Verify

```bash
ls ~/.config/opencode/agents/swarm.md
cat ~/.config/opencode/agents/swarm.md | head -n 5
opencode --version
```

Inside opencode, you should see `swarm` in the agent list.

## Updating

Re-run the installer — it overwrites:

```bash
curl -fsSL https://raw.githubusercontent.com/morriszdweck/opencode-swarm/main/install.sh | bash
```

Or `git pull && ./install.sh`.

## Uninstall

```bash
curl -fsSL https://raw.githubusercontent.com/morriszdweck/opencode-swarm/main/uninstall.sh | bash
# or
./uninstall.sh --global
./uninstall.sh --project
```

## Troubleshooting

| Issue | Fix |
|---|---|
| `opencode: command not found` | Install opencode first: https://opencode.ai |
| Swarm not showing | Quit and restart opencode (config is loaded once at startup) |
| Permission denied | `chmod +x install.sh && ./install.sh` |
| `curl: command not found` | Use `wget -qO- ... \| bash` or clone method |
| Custom config dir | Set `XDG_CONFIG_HOME` before running installer |

## What gets installed

- `agents/swarm.md` — the queen orchestrator
- `agents/researcher.md`, `reviewer.md`, `optimizer.md`, `uiux-designer.md` — specialists
- `skills/opencode-swarm/SKILL.md` — auto-loaded skill docs

All are plain markdown — read and edit them directly after install.
