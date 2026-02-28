# codex-chroot container

## Build

Build using your host UID so the container `codex` user matches your local user:

```bash
docker build \
  --build-arg HOST_UID="$(id -u)" \
  -t codex-chroot .
```

## Run

Mount the current directory into `/workspace`:

```bash
docker run --rm -it \
  -v "$(pwd):/workspace" \
  codex-chroot codex
```

Open an interactive bash shell instead of codex:

```bash
./codex-chroot --bash
```

Minimal readiness check (runs codex command from image):

```bash
docker run -t codex-chroot codex
```
