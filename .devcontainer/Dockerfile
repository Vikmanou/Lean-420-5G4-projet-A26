FROM debian:trixie-slim

ARG ELAN_VERSION=v4.2.4
ARG LEAN4_VSCODE_VERSION=0.0.242
ARG LEAN4_VSCODE_SHA256=c0cbb96ac65e1c1787ed37b820e06e69494539a21bb81d7bc956d0043f4c59e0

RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates curl git procps unzip wget \
 && rm -rf /var/lib/apt/lists/* \
 && useradd -m -s /bin/bash dev \
 && mkdir /workspace && chown dev:dev /workspace \
 && git config --system --add safe.directory '*'

USER dev
WORKDIR /home/dev
ENV PATH=/home/dev/.elan/bin:$PATH \
    GIT_CEILING_DIRECTORIES=/workspace/.lake/packages

COPY --chown=dev:dev lean-toolchain /tmp/lean-toolchain
RUN T="$(tr -d '\r\n' < /tmp/lean-toolchain)" \
 && curl -fsSL "https://github.com/leanprover/elan/releases/download/${ELAN_VERSION}/elan-$(uname -m)-unknown-linux-gnu.tar.gz" | tar -xz \
 && ./elan-init -y --no-modify-path --default-toolchain none \
 && elan toolchain install "$T" && elan default "$T" \
 && rm elan-init /tmp/lean-toolchain

RUN V="${LEAN4_VSCODE_VERSION}" E="$HOME/.vscode-server/extensions" \
 && D="$E/leanprover.lean4-$V" \
 && curl -fsSL -o /tmp/x.vsix "https://github.com/leanprover/vscode-lean4/releases/download/v$V/lean4-$V.vsix" \
 && echo "${LEAN4_VSCODE_SHA256}  /tmp/x.vsix" | sha256sum -c - \
 && unzip -q /tmp/x.vsix 'extension/*' -d /tmp/x \
 && mkdir -p "$E" && mv /tmp/x/extension "$D" && rm -rf /tmp/x /tmp/x.vsix \
 && printf '[{"identifier":{"id":"leanprover.lean4"},"version":"%s","location":{"$mid":1,"path":"%s","scheme":"file"},"relativeLocation":"leanprover.lean4-%s"}]' "$V" "$D" "$V" > "$E/extensions.json"

WORKDIR /workspace
COPY --chown=dev:dev lean-toolchain lakefile.lean lake-manifest.json Pe.lean ./
COPY --chown=dev:dev ffi ./ffi
RUN lake exe cache get && rm -rf "$HOME/.cache/mathlib" \
 && lake build Pe \
 && lake build --no-build Mathlib Pe \
 && test -z "$(find .lake -name '*.olean' -empty)"