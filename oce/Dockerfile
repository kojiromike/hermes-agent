# syntax=docker/dockerfile:1
# Packaging on top of upstream's image for openCoreEMR's Hermes deployment:
# hermes-webui and the PyYAML it needs. docker-bake.hcl builds upstream's
# Dockerfile as the `hermes` context, so everything else is upstream's image.
#
# hermes-webui imports Hermes's own modules, so it runs on Hermes's Python,
# not in its own image. Its published image is only the source of its code.

FROM ghcr.io/nesquena/hermes-webui:0.52.786@sha256:05a0e3b0b70f66b84bc71dce1998786f6df49dfa2b4c654534c7eb73b973f478 AS webui

# Hermes's Python (3.14) lacks PyYAML, which hermes-webui needs. It goes in a
# directory of its own, on the web UI's PYTHONPATH only, so Hermes's
# environment is unchanged.
FROM python:3.14-slim@sha256:f57c4c23b985d95deea5bc5249e2f9c8a512b4cc9d5d3fd31900cbd2f5f0a604 AS webui-site
COPY webui-requirements.txt /tmp/webui-requirements.txt
RUN pip install --no-cache-dir --require-hashes --only-binary=:all: \
      --target /out/site -r /tmp/webui-requirements.txt

FROM hermes
COPY --from=webui /apptoo /opt/hermes-webui/app
COPY --from=webui-site /out/site /opt/hermes-webui/site
