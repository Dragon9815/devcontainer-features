# Persistent Claude Code config (claude-config)

Mounts the Docker volume `claude-code-config` at `/opt/claude-config` and sets
`CLAUDE_CONFIG_DIR` to it. Claude Code's login, settings, memory and session
history then survive container rebuilds and are shared by every dev container
that uses this feature.

## Use in every dev container

Add to the VS Code **user** `settings.json` on the host:

```json
"dev.containers.defaultFeatures": {
    "ghcr.io/dragon9815/devcontainer-features/claude-config:1": {}
}
```

## Notes

- The volume's owner is set by the first container that creates it. Containers
  whose user has a different UID cannot write to it. On Linux, VS Code by
  default changes the container user's UID to match the host, so this
  normally lines up.
- To start over: `docker volume rm claude-code-config`.
