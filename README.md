# Pangaea Images

Docker images used for CI runners, development environments, and [Redmine](https://www.redmine.org/) automation.

## Images

### 1. `runner`

GitHub Actions build and test environment based on Debian 13, including Node.js, Python, .NET, Playwright, Git LFS, and common command-line tools.

Example usage:

```yaml
jobs:
  run-playwright:
    runs-on: ubuntu-latest
    container: ghcr.io/pangaeatech/images/runner:latest
    steps:
      - uses: actions/checkout@v7
      - run: npm ci
      - run: playwright test
      - uses: actions/upload-artifact@v7
        with:
          name: playwright-results
          path: playwright-report
```

### 2. `devenv`

Interactive Debian 13 development environment with the runner toolchain plus Neovim, Copilot.vim, OpenCode, rcm, and persistent dotfile support. 

Example usage:

```bash
docker pull ghcr.io/pangaeatech/images/devenv:latest

mkdir -p $HOME/.config/devenv/home
echo "$(id -nu):x:$(id -u):$(id -g):$(id -nu):/home/nonroot:/bin/bash" > $HOME/.config/devenv/passwd
docker run -it -u $(id -u):$(id -g) \
  -v $HOME/.config/devenv/passwd:/etc/passwd:ro \
  -v $HOME/projects/dotfiles:/mnt/dotfiles:ro \
  -v $HOME/.config/devenv/home:/home/nonroot \
  -v .:/home/nonroot/work \
  -w /home/nonroot/work \
  ghcr.io/pangaeatech/images/devenv:latest bash -l
```

### 3. `rmsync`

Minimal Alpine environment for Redmine automation using Node.js and common document and command-line tools. Used in [Pangaea Reusable Workflows](https://github.com/pangaeatech/.github) 

Example usage:

```yaml
jobs:
  update-redmine:
    runs-on: ubuntu-latest
    container: ghcr.io/pangaeatech/images/rmsync:latest
    steps:
      - run: |
          curl -s -X GET -H "X-Redmine-API-Key: ${RM_KEY}" "$RM_URL/issues.json?project_id=${RM_PROJ}&cf_${RM_FIELD_ID}=${PR_NUM}&status_id=*" > /tmp/issues.txt
          jq --null-input --arg key "$RM_KEY" --arg body "$BODY" '{key:$key,issue:{notes:$body}}' > /tmp/body.json
          for RM_ISSUE in $(cat /tmp/issues.txt | jq '.issues[]?.id'); do
          curl -s -X PUT -H "Content-Type: application/json" -d "@/tmp/body.json" "${RM_URL}/issues/${RM_ISSUE}.json"
          done;
        env:
          PR_NUM: ${{ inputs.pr_num }}
          BODY: ${{ inputs.body }}
          RM_PROJ: ${{ inputs.rm_project_id }}
          RM_FIELD_ID: ${{ inputs.rm_field_id }}
          RM_URL: ${{ inputs.rm_url }}
          RM_KEY: ${{ secrets.rm_key }}
```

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
