# Website architecture

The Next.js App Router serves the homepage and a dynamic health route.
The standalone package includes the static assets and discovery files.
The infrastructure flake pins this repository independently. Its source-only
platform input provides the build and tests without evaluating any hosts.

Production promotion requires a reviewed infrastructure change and staging evidence.

See [website operations](https://github.com/unixteletype/nixos/blob/main/docs/websites.md).
