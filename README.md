# Pangaea Images

Docker images used for CI runners, development environments, and [Redmine](https://www.redmine.org/) automation.

## Images

| Image | Purpose |
| --- | --- |
| `runner` | GitHub Actions build and test environment based on Debian 13, including Node.js, Python, .NET, Playwright, Git LFS, and common command-line tools. |
| `devenv` | Interactive Debian 13 development environment with the runner toolchain plus Neovim, Copilot.vim, OpenCode, rcm, and persistent dotfile support. |
| `rmsync` | Minimal Alpine environment for Redmine automation using Node.js and common document and command-line tools. |

## Requirements

- Docker with BuildKit or the `docker buildx` command
- Access to the external package registries referenced by each Dockerfile

## Build locally

Build an individual image from the repository root:

```bash
docker buildx build --file runner/Dockerfile runner
docker buildx build --file devenv/Dockerfile devenv
docker buildx build --file rmsync/Dockerfile rmsync
```

To produce a local image that can be run, add a tag and load it into Docker:

```bash
docker buildx build --load --tag images-devenv:local --file devenv/Dockerfile devenv
docker run --rm -it images-devenv:local
```

The development image defaults to `/home/nonroot/work`. Mount a host workspace there when needed. If `/mnt/dotfiles` is mounted, the shell bootstrap installs dotfiles with `rcup` on first use.

## Published images

Pushing a `v*` tag builds every Dockerfile and publishes versioned and `latest` images to GitHub Container Registry:

```text
ghcr.io/pangaeatech/images/<image>:<version>
ghcr.io/pangaeatech/images/<image>:latest
```

Pull requests and pushes to `main` build the images without publishing them.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for the development and pull request process.

## Security

See [SECURITY.md](SECURITY.md) for supported versions and instructions for privately reporting vulnerabilities.

## License

Licensed under the [MIT License](LICENSE).
