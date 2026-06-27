# actions-runner

Custom GitHub Actions runner image for ARC `gha-runner-scale-set`.

It starts from the official GitHub runner image and adds the native build
toolchain required by Go tests that use cgo or `-race`.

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

## Smoke Test

```bash
docker run --rm ghcr.io/trungdlp/actions-runner:2.335.1 gcc --version
```

## Release

Create a git tag matching the upstream runner version:

```bash
git tag 2.335.1
git push origin main 2.335.1
```
