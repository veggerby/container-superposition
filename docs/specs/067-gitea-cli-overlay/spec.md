---
spec: '067-gitea-cli-overlay'
title: 'Gitea CLI Overlay'
status: 'Final'
review_gate: 'INDEPENDENT'
owner: 'delivery-interrogator'
created: '2026-12-22'
updated: '2026-12-22'
related_foundation:
    - 'docs/foundation.md'
taxonomy:
    - 'OVERLAY-NEW'
---

# Gitea CLI Overlay

## Problem

Developers using a Gitea instance need its official `tea` CLI in their devcontainer without setting up a Gitea server or installing the CLI by hand. No existing overlay or preset installs `tea`.

## Acceptance Criteria

- [ ] AC-067-01: Selecting the built-in `gitea-cli` overlay works on plain and Compose stacks and adds no service, ports, credential bindings, or required overlays.
- [ ] AC-067-02: On Linux amd64 and arm64, setup installs a pinned, integrity-checked official `tea` release on PATH. `tea --version` works without a Gitea login.
- [ ] AC-067-03: Overlay docs explain how to select the overlay and configure a Gitea login manually. The changelog, generated catalog docs, and project schema include the new overlay.
- [ ] AC-067-04: Acceptance coverage verifies that generation includes the CLI setup. Repository validation passes and runtime evidence distinguishes tested architectures from those not executed.

## Non-goals

- Running Gitea Server, importing host login state, or automating token provisioning.
- Introducing a new overlay category, installer framework, or dependency on the Go runtime overlay.

## Evidence and Constraints

- [Official `tea` releases](https://gitea.com/gitea/tea/releases) publish Linux amd64 and arm64 artifacts.
- The published [third-party Tea feature](https://github.com/sliekens/devcontainer-features/tree/main/src/tea) adds a host config bind mount and lifecycle behavior outside the requested CLI-only scope. Reuse the repository's existing overlay setup mechanism instead.
