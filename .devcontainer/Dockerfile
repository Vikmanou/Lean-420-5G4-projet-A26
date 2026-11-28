# Debian with elan preinstalled. elan reads the Lean version from lean-toolchain.
FROM ghcr.io/bare-devcontainer/lean:4

USER root
RUN ln -s /home/dev/.elan/bin/* /usr/local/bin/
USER dev
