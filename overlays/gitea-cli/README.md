# Gitea CLI (tea)

Installs the official Gitea CLI, `tea`, to work with issues, pull requests and releases on an existing Gitea instance. The overlay works with plain and Compose stacks. It does not start Gitea, expose ports, mount host configuration or log in for you.

## Add to a project

Add `gitea-cli` to the project's `superposition.yml`:

```yaml
overlays:
    - gitea-cli
```

Run `cs regen`, then rebuild or recreate the devcontainer. Setup downloads and verifies the pinned [Tea v0.16.0 release](https://gitea.com/gitea/tea/releases/tag/v0.16.0) for Linux amd64 or arm64 and installs it at `/usr/local/bin/tea`.

## Connect to Gitea

Inside the devcontainer:

```bash
tea --version
tea logins add
tea issues list
```

Follow the login prompts for your Gitea instance. Keep tokens out of `superposition.yml` and source control. For repository-specific commands, run `tea` from a checkout with a remote on your Gitea instance.
