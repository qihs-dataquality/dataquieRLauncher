# syntax=docker/dockerfile:1.7
ARG DATAQUIER_RUNTIME
FROM ${DATAQUIER_RUNTIME}

ARG LAUNCHER_PROFILE=generic
ARG VCS_REF

LABEL org.opencontainers.image.source="https://gitlab.com/libreumg/dataquier-launcher" \
      org.opencontainers.image.revision="${VCS_REF}" \
      org.opencontainers.image.title="dataquieR Launcher"

COPY --chown=65532:65532 \
    app/dataquieRLauncher/server.R \
    app/dataquieRLauncher/ui.R \
    /opt/dataquieRLauncher/
COPY --chown=65532:65532 \
    app/dataquieRLauncher/www/index.html \
    app/dataquieRLauncher/www/xxx.html \
    /opt/dataquieRLauncher/www

USER 65532:65532
WORKDIR /opt/dataquieRLauncher
RUN test "$LAUNCHER_PROFILE" = "generic"

ENV DATAQUIER_DATA_SOURCE="${LAUNCHER_PROFILE}" \
    HOME="/home/dataquier" \
    TMPDIR="/tmp/dataquier" \
    DATAQUIER_SESSION_ROOT="/opt/dataquieRLauncher/www/sessions"

EXPOSE 3838

CMD ["/usr/local/bin/R", "-e", "shiny::runApp('/opt/dataquieRLauncher', port=3838, host='0.0.0.0')"]
