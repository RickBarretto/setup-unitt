#!/usr/bin/env bash
set -euo pipefail

fail() {
    printf 'setup-unitt: %s\n' "$*" >&2
    exit 1
}

stage="$(cd "$1" && pwd)"
bin_dir="$stage/bin"
source "$(dirname "${BASH_SOURCE[0]}")/package-inputs.sh"

launcher=unitt
package_root="$HOME/.arturo/packages"
case "$(uname -s)" in
    Linux) os=linux ;;
    Darwin) os=macos ;;
    FreeBSD) os=freebsd ;;
    MINGW*|MSYS*)
        os=windows
        launcher=unitt.exe
        package_root="$(cygpath -u "$USERPROFILE")/.arturo/packages"
        ;;
    *) fail "Unsupported operating system." ;;
esac

install_package() {
    local name="$1" pin="$2"
    if [[ "$os" == freebsd && -d "$stage/packages" ]]; then
        [[ -f "$package_root/specs/$name/$pin.art" &&
           -f "$package_root/cache/$name/$pin/info.art" ]] ||
            fail "The host did not stage $name@$pin."
        return
    fi
    command -v arturo >/dev/null || fail "Put Arturo on PATH before installing packages."
    for delay in 0 5 15; do
        sleep "$delay"
        if arturo -p install "$name" "$pin" &&
            [[ -f "$package_root/cache/$name/$pin/info.art" ]]; then
            return
        fi
    done
    fail "Arturo did not install $name@$pin."
}

if [[ "$os" == freebsd && -d "$stage/packages" ]]; then
    mkdir -p "$package_root"
    cp -R "$stage/packages/specs" "$stage/packages/cache" "$package_root/"
    shopt -s nullglob
    for manifest in "$stage/package-launchers/"*; do
        entry="$package_root/$(cat "$manifest")"
        [[ -f "$entry" ]] || fail "Missing staged executable source: $entry"
        mkdir -p "$package_root/bin"
        package_launcher="$package_root/bin/${manifest##*/}"
        printf '#!/usr/bin/env bash\nexec arturo %q "$@"\n' "$entry" > "$package_launcher"
        chmod +x "$package_launcher"
    done
    shopt -u nullglob
fi

mkdir "$bin_dir"
if [[ "$distribution" == bundled ]]; then
    case "$(uname -m)" in
        x86_64|amd64) arch=amd64 ;;
        arm64|aarch64) arch=arm64 ;;
        *) fail "Unsupported architecture for a bundled release." ;;
    esac
    archive="$stage/unitt.zip"
    url="https://github.com/RickBarretto/unitt/releases/download/v$version/unitt-$os-$arch.zip"
    curl --fail --location --silent --show-error --retry 2 --output "$archive" "$url" ||
        fail "Could not download Unitt $version for $os/$arch."
    if command -v unzip >/dev/null; then
        unzip -q "$archive" -d "$bin_dir"
    else
        python3 -m zipfile -e "$archive" "$bin_dir"
    fi
    [[ -f "$bin_dir/$launcher" && -f "$bin_dir/unitt-runtime/worker.art" ]] ||
        fail "The release archive must include the executable and worker sources."
    chmod +x "$bin_dir/$launcher"
    installed_version="$("$bin_dir/$launcher" --version)"
else
    install_package unitt "$version"
    entry="$package_root/cache/unitt/$version/src/app.art"
    [[ -f "$entry" ]] || fail "The Unitt package is missing src/app.art."
    if [[ "$os" == windows ]]; then
        printf '@echo off\r\narturo "%s" %%*\r\n' "$(cygpath -aw "$entry")" > "$bin_dir/unitt.bat"
        installed_version="$(arturo "$(cygpath -aw "$entry")" --version)"
    else
        printf '#!/usr/bin/env bash\nexec arturo %q "$@"\n' "$entry" > "$bin_dir/unitt"
        chmod +x "$bin_dir/unitt"
        installed_version="$("$bin_dir/unitt" --version)"
    fi
fi
[[ "${installed_version%$'\r'}" == "$version" ]] ||
    fail "Expected Unitt $version, got $installed_version."

for plugin in ${plugins[@]+"${plugins[@]}"}; do
    install_package "${plugin%@*}" "${plugin##*@}"
done

: > "$stage/package-path"
if [[ -d "$package_root/bin" ]]; then
    package_bin="$package_root/bin"
    if [[ "$os" == windows ]]; then
        package_bin="$(cygpath -aw "$package_bin")"
    fi
    printf '%s\n' "$package_bin" > "$stage/package-path"
fi
