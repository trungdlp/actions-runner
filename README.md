# actions-runner

Custom GitHub Actions runner image for ARC `gha-runner-scale-set`.

It starts from the official GitHub runner image and adds the native build
toolchain required by Go tests that use cgo or `-race`. The image also
prepares `/usr/share/dotnet` so `actions/setup-dotnet` can install SDKs while
the job runs as the non-root `runner` user.

## Versioning

Image tags follow the upstream GitHub Actions runner image version exactly.

```text
ghcr.io/trungdlp/actions-runner:2.335.1
```

That tag is built from:

```text
ghcr.io/actions/actions-runner:2.335.1
```

## Included Packages

- `build-essential`
- `pkg-config`

## Included Environment

- `DOTNET_INSTALL_DIR=/usr/share/dotnet`
- `/usr/share/dotnet` on `PATH`

## ARC Usage

```yaml
template:
  spec:
    containers:
      - name: runner
        image: ghcr.io/trungdlp/actions-runner:2.335.1
        command: ["/home/runner/run.sh"]
```

## Build Locally

```bash
docker build \
  --build-arg RUNNER_VERSION=2.335.1 \
  -t ghcr.io/trungdlp/actions-runner:2.335.1 .
```

Manual publish runs accept separate `runner_version` and `image_tag` inputs, so
the same upstream runner image can be rebuilt into a temporary or release tag.
Git pushes still publish the default runner version tag plus a unique `sha-*`
tag.

## Smoke Test

```bash
docker run --rm ghcr.io/trungdlp/actions-runner:2.335.1 gcc --version
```

```bash
docker run --rm ghcr.io/trungdlp/actions-runner:2.335.1 \
  bash -lc 'test -w /usr/share/dotnet && test "$DOTNET_INSTALL_DIR" = /usr/share/dotnet'
```

## Release

Create a git tag matching the upstream runner version:

```bash
git tag 2.335.1
git push origin main 2.335.1
```
