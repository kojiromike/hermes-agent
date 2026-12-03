# Builds the image openCoreEMR runs: upstream's Dockerfile, then oce/Dockerfile
# on top of it. Run from the repository root:
#
#   TAG=v0.23.5-oce.1 docker buildx bake -f oce/docker-bake.hcl --push

variable "IMAGE" {
  default = "ghcr.io/kojiromike/hermes-agent"
}

variable "TAG" {
  default = "dev"
}

variable "REVISION" {
  default = ""
}

group "default" {
  targets = ["oce"]
}

# Upstream's own image, built the way its docker.yml builds the default
# (non-desktop) variant.
target "hermes" {
  context    = "."
  dockerfile = "Dockerfile"
  platforms  = ["linux/amd64"]
  args = {
    HERMES_BOT_DESKTOP = "0"
  }
}

target "oce" {
  context    = "oce"
  dockerfile = "Dockerfile"
  contexts = {
    hermes = "target:hermes"
  }
  platforms = ["linux/amd64"]
  tags      = ["${IMAGE}:${TAG}"]
  labels = {
    "org.opencontainers.image.source"   = "https://github.com/kojiromike/hermes-agent"
    "org.opencontainers.image.revision" = REVISION
    "org.opencontainers.image.version"  = TAG
  }
}
