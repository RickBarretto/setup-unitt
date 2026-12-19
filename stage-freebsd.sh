#!/usr/bin/env bash
set -euo pipefail

fail() {
    printf 'setup-unitt: %s\n' "$*" >&2
    exit 1
}

source "$(dirname "${BASH_SOURCE[0]}")/package-inputs.sh"

# Bundled Unitt only needs its release archive when there are no packages.
requests=()
if [[ "$distribution" == script ]]; then
    requests+=("unitt@$version")
fi
requests+=("${plugins[@]}")
if (( ${#requests[@]} == 0 )); then
    exit 0
fi

stage="$1"
scratch="$(mktemp -d "${RUNNER_TEMP:-${TMPDIR:-/tmp}}/setup-unitt-packages.XXXXXXXX")"
trap 'rm -rf "$scratch"' EXIT

case "$(uname -s):$(uname -m)" in
    Linux:x86_64|Linux:amd64) arch=amd64 ;;
    Linux:aarch64|Linux:arm64) arch=arm64 ;;
    *) fail "FreeBSD package staging requires a Linux host on AMD64 or ARM64." ;;
esac

# Use Arturo itself to resolve registry dependencies into an isolated home.
bootstrap_version=0.11.0
archive="arturo-$bootstrap_version-linux-$arch.zip"
curl --fail --location --silent --show-error --retry 2 \
    "https://github.com/arturo-lang/arturo/releases/download/v$bootstrap_version/$archive" \
    --output "$scratch/$archive"
if command -v unzip >/dev/null; then
    unzip -q "$scratch/$archive" -d "$scratch/arturo"
else
    python3 -m zipfile -e "$scratch/$archive" "$scratch/arturo"
fi
host_arturo="$scratch/arturo/arturo"
chmod +x "$host_arturo"

host_home="$scratch/home"
mkdir "$host_home"
package_root="$host_home/.arturo/packages"
for request in "${requests[@]}"; do
    name="${request%@*}"
    pin="${request##*@}"
    spec="$package_root/specs/$name/$pin.art"
    source_dir="$package_root/cache/$name/$pin"

    # A previous successful install may have pulled in this exact version.
    if [[ -f "$spec" && -f "$source_dir/info.art" ]]; then
        continue
    fi

    if ! output="$(HOME="$host_home" "$host_arturo" -p install "$name" "$pin" 2>&1)"; then
        printf '%s\n' "$output" >&2
        fail "Could not stage $request on the host."
    fi
    printf '%s\n' "$output"
    # Arturo can exit zero after a download or dependency error.
    if ! grep -Fxq '  Done.' <<< "$output" ||
       [[ ! -f "$spec" || ! -f "$source_dir/info.art" ]]; then
        fail "Arturo did not complete the host install of $request."
    fi
done

mkdir "$stage/packages" "$stage/package-launchers"
cp -R "$package_root/specs" "$package_root/cache" "$stage/packages/"

# Arturo writes host-absolute paths into package launchers. Keep just their
# source paths relative to the package root so the guest can rebuild them.
shopt -s nullglob
prefix="arturo $package_root/"
suffix=' "$@"'
for launcher in "$package_root/bin/"*; do
    command_line="$(sed -n '2p' "$launcher")"
    [[ "$command_line" == "$prefix"*"$suffix" ]] ||
        fail "Unrecognized Arturo package launcher: ${launcher##*/}."
    entry="${command_line#"$prefix"}"
    entry="${entry%"$suffix"}"
    [[ "$entry" == cache/* && -f "$package_root/$entry" ]] ||
        fail "Missing source for package launcher: ${launcher##*/}."
    printf '%s\n' "$entry" > "$stage/package-launchers/${launcher##*/}"
done
