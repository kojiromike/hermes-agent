# openCoreEMR packaging

`local-build` is upstream's latest release tag we run, with our fix branches merged in and this directory added. Nothing is based on it: at each upstream release, cut it again from the new tag and merge back only the fix branches still needed.

The divergence inventory (every fix branch carried here, why, and its upstream status) is the pinned issue on this fork.

## Release

Tag the `local-build` commit to ship as `oce/vX.Y.Z-oce.N`, where `vX.Y.Z` is the upstream release it is cut from and `N` counts our builds on it:

```bash
git tag -s oce/v0.23.5-oce.1 -m 'v0.23.5 with local-build divergences'
git push fork oce/v0.23.5-oce.1
```

`.github/workflows/oce-image.yml` then builds `oce/docker-bake.hcl` and pushes `ghcr.io/kojiromike/hermes-agent:v0.23.5-oce.1` with a provenance attestation.

## What the image adds

`oce/Dockerfile` adds hermes-webui, copied from its published image, and the PyYAML it needs on Hermes's Python. Both are pinned by digest or hash in this directory, and Dependabot (configured in `.github/dependabot.yml`, read from `local-build` as the fork's default branch) opens weekly PRs against `local-build` to move them.
