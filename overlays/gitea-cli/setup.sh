#!/usr/bin/env bash
set -euo pipefail

# shellcheck source=setup-utils.sh
source "$(dirname "${BASH_SOURCE[0]}")/setup-utils.sh"

detect_arch
TEA_VERSION=0.16.0

# Raw binary hashes checked against the decompressed upstream .xz artifacts
# after verifying those artifacts with the upstream .xz.sha256 files.
case "$CS_ARCH" in
    amd64) checksum=9c142c8a0b31485eea2387031c1c404f12b7141075eb4ffbd7ced49441590636 ;;
    arm64) checksum=0e14a036322eeb1fc55e266acafeb8490e523ed99f9232034ae74861e2339879 ;;
esac

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT
curl -fsSL "https://gitea.com/gitea/tea/releases/download/v${TEA_VERSION}/tea-${TEA_VERSION}-linux-${CS_ARCH}" -o "$tmpdir/tea"
printf '%s  %s\n' "$checksum" "$tmpdir/tea" | sha256sum --check
sudo install -m 0755 "$tmpdir/tea" /usr/local/bin/tea
/usr/local/bin/tea --version
