# Contributing

Thank you for contributing. Contributions that improve reproducibility, security, maintainability, or developer experience are welcome.

## Before starting

1. Review existing issues and pull requests to avoid duplicate work.
2. For substantial or breaking changes, open an issue before implementing them.
3. Keep each pull request focused on one logical change.
4. Do not include secrets, credentials, private registry tokens, or machine-specific configuration.

## Development workflow

1. Create a branch from `main`.
2. Edit the relevant `Dockerfile` or supporting file.
3. Build every affected image with Docker Buildx:

   ```bash
   docker buildx build --file runner/Dockerfile runner
   docker buildx build --file devenv/Dockerfile devenv
   docker buildx build --file rmsync/Dockerfile rmsync
   ```

4. Run the changed image locally when behavior or installed tooling changed.
5. Rebuild through the same root-directory commands used above before submitting.

## Dockerfile guidelines

- Pin package and base-image versions or digests where the source supports them.
- Minimize layers and remove package-manager caches when practical.
- Prioritize using hardened base images and official language or tooling images.
- Preserve non-root runtime users unless a change explicitly requires root.
- Keep architecture and package-registry assumptions explicit.
- Match the existing indentation and ordering within each Dockerfile.
- Update Renovate metadata when changing a dependency that it manages.

## Pull requests

Include:

- The reason for the change.
- A summary of image or tooling behavior affected.
- The images and commands tested locally.
- Relevant logs for failures or compatibility concerns.
- Any required follow-up for consumers of a published image.

Pushing a non-main branch may automatically create a pull request. Ensure its title and description clearly describe the work. Automated image builds must pass before merge.

## Dependency updates

Renovate and Dependabot manage selected dependencies. Review generated updates for package availability, compatibility, changed defaults, and image-size impact. Do not weaken digest or version pins merely to make a build pass without explaining the reason.

## Security reports

Do not disclose suspected vulnerabilities in public issues or pull requests. Follow [SECURITY.md](SECURITY.md).
