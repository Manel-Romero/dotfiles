# Host tool passthrough when running inside a container
if [ -n "$CONTAINER_ID" ] && command -v distrobox-host-exec >/dev/null 2>&1; then
    for cmd in nvim wl-copy wl-paste xdg-open; do
        command -v "$cmd" >/dev/null 2>&1 || alias "$cmd"="distrobox-host-exec $cmd"
    done
fi
