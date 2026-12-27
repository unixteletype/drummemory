# Drummemory website
Follow the already-deployed Unixteletype website pattern: independent pinned
static website flake for Apple Silicon and x86_64 Linux, www canonical host
served through existing Nginx and Cloudflare Tunnel. Preserve existing public
content; add canonical metadata, robots and sitemap. Redirect apex requests
with path and query intact. No changes to unrelated domains, credentials or
billing. Retain the previous NixOS system and mutable site files for rollback.
