# drummemory

```sh
nix run .#dev
```

Edit `app/page.tsx` and `app/globals.css`. Run `nix run .#preview` for a
standalone preview. Set `PORT` for a separate preview alongside development.
Run `nix run .#test` for the locked checks. The Linux suite includes Chromium
and axe. Use `nix develop -c npm ci` to refresh an existing dependency tree.

Production promotion requires a reviewed infrastructure change and staging evidence.

[Contributing](CONTRIBUTING.md) · [Shared interface and recovery](https://github.com/unixteletype/nixos/blob/main/docs/websites.md)
