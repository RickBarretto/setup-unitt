version="${UNITT_VERSION#v}"
distribution="$UNITT_DISTRIBUTION"
version_pattern='^[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z]+([.-][0-9A-Za-z]+)*)?$'
plugin_pattern='^[a-zA-Z0-9][a-zA-Z0-9_-]*$'

[[ "$version" =~ $version_pattern ]] || fail "Expected an exact Unitt version."
case "$distribution" in
    bundled|script) ;;
    *) fail "Expected distribution 'bundled' or 'script'." ;;
esac

plugins=()
# Bash 3.2 treats an empty array as unset under nounset.
while IFS= read -r plugin; do
    plugin="${plugin%$'\r'}"
    [[ -n "$plugin" ]] || continue
    name="${plugin%@*}"
    pin="${plugin##*@}"
    [[ "$name" =~ $plugin_pattern && "$name" != unitt && "$pin" =~ $version_pattern ]] ||
        fail "Expected each plugin in package@version form."
    for previous in ${plugins[@]+"${plugins[@]}"}; do
        [[ "${previous%@*}" != "$name" ]] || fail "Plugin $name was specified more than once."
    done
    plugins+=("$plugin")
done <<< "$UNITT_PLUGINS"
