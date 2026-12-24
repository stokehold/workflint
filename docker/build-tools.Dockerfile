# Not built. The docker-build job of .github/workflows/release.yml reads these
# two image references, so that Dependabot updates their pins with the base
# images of docker/Dockerfile.

# The BuildKit of the docker-container builder.
FROM moby/buildkit:v0.35.2@sha256:806a47f64ca083ba5729962932a9a5221cce2caf09948e20e671161835091f0c AS buildkit

# The scanner that writes the SBOM attestations.
FROM docker/buildkit-syft-scanner:1.13.0@sha256:a190379321cf51fba8c284a1834555b55e7bf58d577d574db23370461defc430 AS sbom-scanner
