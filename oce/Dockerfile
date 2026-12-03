# syntax=docker/dockerfile:1
# Packaging on top of upstream's image for openCoreEMR's Hermes deployment:
# hermes-webui and the PyYAML it needs. docker-bake.hcl builds upstream's
# Dockerfile as the `hermes` context, so everything else is upstream's image.
#
# hermes-webui imports Hermes's own modules, so it runs on Hermes's Python,
# not in its own image. Its published image is only the source of its code.

FROM ghcr.io/nesquena/hermes-webui:0.52.757@sha256:322aa62ee4bc6897f46bc59aa9669ac460e2119d5fcc22efdc5c3f833562747c AS webui

# Hermes's Python (3.14) lacks PyYAML, which hermes-webui needs. It goes in a
# directory of its own, on the web UI's PYTHONPATH only, so Hermes's
# environment is unchanged.
FROM python:3.15-slim@sha256:08a4c22c92b79ec821a7ad49768480039ee5b7accac3955228e75366e30abc8e AS webui-site
COPY webui-requirements.txt /tmp/webui-requirements.txt
RUN pip install --no-cache-dir --require-hashes --only-binary=:all: \
      --target /out/site -r /tmp/webui-requirements.txt

FROM hermes
COPY --from=webui /apptoo /opt/hermes-webui/app
COPY --from=webui-site /out/site /opt/hermes-webui/site
