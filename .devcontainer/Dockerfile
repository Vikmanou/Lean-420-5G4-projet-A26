FROM debian:trixie-slim

ARG ELAN_VERSION=v4.1.2

RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates curl git zstd \
 && rm -rf /var/lib/apt/lists/* \
 && useradd -m -s /bin/bash dev \
 && mkdir /workspace && chown dev:dev /workspace

USER dev
WORKDIR /home/dev
ENV PATH=/home/dev/.elan/bin:$PATH

# elan without default toolchain
COPY lean-toolchain /tmp/lean-toolchain
RUN case "$(uname -m)" in x86_64) A=x86_64; S=linux;; aarch64) A=aarch64; S=linux_aarch64;; esac \
 && V="$(sed -n 's|^leanprover/lean4:v||p' /tmp/lean-toolchain)" \
 && D="$HOME/.elan/toolchains/leanprover--lean4---v$V" \
 && curl -fsSL "https://github.com/leanprover/elan/releases/download/${ELAN_VERSION}/elan-${A}-unknown-linux-gnu.tar.gz" \
    | tar -xz \
 && ./elan-init -y --default-toolchain none --no-modify-path \
 && rm elan-init \
 && mkdir -p "$D" \
 && curl -fsSL "https://github.com/leanprover/lean4/releases/download/v$V/lean-$V-$S.tar.zst" \
    | tar --zstd -x --strip-components=1 -C "$D" \
 && elan default "leanprover/lean4:v$V"

# Mathlib from the cache
WORKDIR /workspace
COPY --chown=dev:dev lean-toolchain lakefile.lean lake-manifest.json ./
RUN lake exe cache get

# C FFI library
COPY --chown=dev:dev Pe.lean ./
COPY --chown=dev:dev ffi ./ffi
RUN lake build Pe