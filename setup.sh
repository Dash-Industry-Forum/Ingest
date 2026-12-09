#!/bin/bash

# Pull the latest build image
# Builder image, pinned by digest so that every build uses the same
# toolchain. To move to a newer image, pull dashif/specs-builder:latest,
# check the output and update the digest here, in the .bat files and
# in README.md.
IMG=dashif/specs-builder@sha256:22b35126c1261ade860913d1d035bce0a50f3884a45f32a6803c90129cb50f57
docker pull ${IMG}
