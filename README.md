# dataquieR Launcher container source

This repository contains the public launcher layer used by the generic
[`dataquality/dataquier`](https://hub.docker.com/r/dataquality/dataquier)
container image.

The image provides a browser-based interface for creating data-quality
reports with the
[`dataquieR`](https://gitlab.com/libreumg/dataquier) R package.

## Run the image

```sh
docker run --rm -p 3838:3838 dataquality/dataquier:latest
```

Then open <http://localhost:3838/>.

The image listens on port 3838 without TLS. Deployments should provide TLS and
access control in a reverse proxy or container platform.

## Report author

To set the name shown under **Report information → author**, pass `FULLNAME`
when starting the container. For example, this report will credit Alex Morgan:

```sh
docker run --rm -p 3838:3838 -e FULLNAME="Alex Morgan" dataquality/dataquier
```

Add the following to the app specification in your ShinyProxy configuration:

```yaml
container-env:
  FULLNAME: "#{proxy.userId}"
```

When ShinyProxy starts a separate container for each signed-in user, it
expands `#{proxy.userId}` to that person's login. For example, a user signed
in as `alex.morgan` will see `alex.morgan` as the report author.

## Source correspondence

`SHA256SUMS` covers every exported source payload file; it excludes itself and
the digest file. `SOURCE_MANIFEST_SHA256` is the SHA-256 digest of that
manifest and is also stored in the image's
`org.opencontainers.image.revision` label. This connects the image to the
public snapshot without exposing private repository history.

The runtime base image is built separately. The Dockerfile therefore requires
the digest-pinned `DATAQUIER_RUNTIME` build argument.

`IMAGE_DIGEST` identifies the exact Docker Hub manifest published from this
source snapshot. It is delivery metadata and is intentionally excluded from
`SHA256SUMS`, which covers only the source payload. The GitHub mirror runs a
weekly Trivy scan against that immutable digest, uploads JSON, SARIF, and
CycloneDX evidence, and fails when Trivy reports a Critical vulnerability.
This hard gate covers the productive Docker Hub image; tool-heavy internal
CI/build images retain scan evidence without using findings as a release gate.

GitLab is the publication source for this snapshot. The GitHub repository is a
commit-identical mirror and does not build or publish a second image.

Docker Hub's **Dockerfile** tab is intentionally empty. Docker Hub populates
that proprietary view only for its own deprecated automated builds. This
repository's [Dockerfile](Dockerfile) is the authoritative build definition;
GitLab CI builds and scans it, then copies the verified image manifest to
Docker Hub without rebuilding it there.

## License

BSD 2-Clause License. See [LICENSE](LICENSE).
