# DASH-IF Ingest Specification

See [Document Authoring Kit](https://dashif.org/DocumentAuthoring/) for details on document authoring process.

# Output Documents

Most recent output from the **master** branch:

[![Build status of master branch](https://github.com/Dash-Industry-Forum/Ingest/actions/workflows/publish.yml/badge.svg?branch=master)](https://github.com/Dash-Industry-Forum/Ingest/actions/workflows/publish.yml)

* [HTML document](http://dashif.org/Ingest/)
* [PDF document](http://dashif.org/Ingest/Ingest.pdf)

# Document authoring

See [Document Authoring Kit](https://dashif.org/DASH-IF-IOP/authoring/) for details on document authoring process and the relevant tooling.

## Local build

`setup.sh` / `setup.bat` pull the builder image and `build.sh` / `build.bat` run it. The output is written to `dist/` (`index.html` and `Ingest.pdf`).

The scripts use the builder image pinned by digest:

```
dashif/specs-builder@sha256:22b35126c1261ade860913d1d035bce0a50f3884a45f32a6803c90129cb50f57
```

For a non-interactive build (for example in a script) set `OPTS` to an empty value: `OPTS= ./build.sh`.

The HTML output is identical for identical input. The PDF differs between runs only in its creation timestamps.

The pin applies to local builds only. The GitHub Actions workflows that build pull requests and publish the `master` branch use a different image (`ghcr.io/dash-industry-forum/dashif-specs:latest`), which is not pinned.
