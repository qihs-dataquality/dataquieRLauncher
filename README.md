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

## Source correspondence

`SHA256SUMS` covers every exported source payload file; it excludes itself and
the digest file. `SOURCE_MANIFEST_SHA256` is the SHA-256 digest of that
manifest and is also stored in the image's
`org.opencontainers.image.revision` label. This connects the image to the
public snapshot without exposing private repository history.

The runtime base image is built separately. The Dockerfile therefore requires
the digest-pinned `DATAQUIER_RUNTIME` build argument.

## License

BSD 2-Clause License. See [LICENSE](LICENSE).
